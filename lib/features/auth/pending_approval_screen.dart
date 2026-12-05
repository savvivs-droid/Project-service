import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/support_contact.dart';
import '../../core/l10n/l10n_extension.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/app_brand.dart';
import '../../core/widgets/language_switcher.dart';
import '../../core/widgets/web_push_banner.dart';
import '../../models/profile.dart';
import '../../services/auth_repository.dart';
import '../../services/profile_repository.dart';

/// Экран клиента, чья регистрация ещё не подтверждена администратором
/// (или отклонена). В личный кабинет он попадёт, как только статус станет
/// approved: экран сам перепроверяет его раз в 20 секунд и при каждом
/// возвращении в приложение, плюс кнопка "Проверить снова".
class PendingApprovalScreen extends StatefulWidget {
  const PendingApprovalScreen({
    super.key,
    required this.profile,
    required this.onApproved,
  });

  final Profile profile;

  /// Статус стал approved — AuthGate перезагружает профиль и открывает
  /// личный кабинет.
  final VoidCallback onApproved;

  @override
  State<PendingApprovalScreen> createState() => _PendingApprovalScreenState();
}

class _PendingApprovalScreenState extends State<PendingApprovalScreen>
    with WidgetsBindingObserver {
  final _profileRepository = ProfileRepository();
  Timer? _timer;
  late String _status = widget.profile.approvalStatus;
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(const Duration(seconds: 20), (_) => _check());
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _check();
  }

  Future<void> _check({bool manual = false}) async {
    if (_checking) return;
    setState(() => _checking = true);
    try {
      final profile = await _profileRepository.fetchCurrentProfile();
      if (!mounted) return;
      if (profile != null && profile.isApproved) {
        widget.onApproved();
        return;
      }
      setState(() => _status = profile?.approvalStatus ?? _status);
      if (manual && _status == 'pending') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.pendingApprovalStillWaiting)),
        );
      }
    } catch (_) {
      // Нет сети — попробуем в следующий раз.
    } finally {
      if (mounted) setState(() => _checking = false);
    }
  }

  Future<void> _call() async {
    final opened = await launchPhoneCall(kSupportPhoneNumber);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.callError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final rejected = _status == 'rejected';

    return Scaffold(
      appBar: AppBar(
        title: const AppBrandAppBarTitle(),
        actions: const [LanguageSwitcher()],
      ),
      body: Column(
        children: [
          if (!rejected) const WebPushBanner(),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: (rejected
                                  ? theme.colorScheme.error
                                  : theme.colorScheme.secondary)
                              .withValues(alpha: 0.12),
                        ),
                        child: Icon(
                          rejected
                              ? Icons.block_outlined
                              : Icons.hourglass_top_rounded,
                          size: 44,
                          color: rejected
                              ? theme.colorScheme.error
                              : theme.colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        rejected
                            ? l10n.registrationRejectedTitle
                            : l10n.pendingApprovalTitle,
                        style: theme.textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        rejected
                            ? l10n.registrationRejectedText
                            : l10n.pendingApprovalText,
                        style: theme.textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 28),
                      if (!rejected)
                        FilledButton.icon(
                          onPressed:
                              _checking ? null : () => _check(manual: true),
                          icon: _checking
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.refresh),
                          label: Text(l10n.pendingApprovalCheck),
                        ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _call,
                        icon: const Icon(Icons.phone_outlined),
                        label: Text(l10n.callUsButton),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () => AuthRepository().signOut(),
                        child: Text(l10n.signOutButton),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
