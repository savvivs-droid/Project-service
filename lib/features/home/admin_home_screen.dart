import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/request_status.dart';
import '../../core/l10n/l10n_extension.dart';
import '../../core/utils/launch_helpers.dart';
import '../../core/widgets/app_brand.dart';
import '../../core/widgets/app_navigation_bar.dart';
import '../../core/widgets/language_switcher.dart';
import '../../core/widgets/web_push_banner.dart';
import '../../models/request_list_item.dart';
import '../../models/establishment.dart';
import '../../models/profile.dart';
import '../../services/auth_repository.dart';
import '../../services/establishment_repository.dart';
import '../../services/registration_repository.dart';
import '../../services/push_notification_service.dart';
import '../../services/request_message_repository.dart';
import '../../services/service_request_repository.dart';
import 'admin_planner_tab.dart';
import 'admin_request_detail_screen.dart';
import 'admin_stats_tab.dart';
import 'establishment_detail_screen.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key, required this.profile});

  final Profile profile;

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _tabIndex = 0;

  // Индекс вкладки "Планировщик" — при переходе на неё перезагружаем
  // данные (вкладки живут в IndexedStack и сами не обновляются).
  static const _plannerTabIndex = 1;
  final _plannerKey = GlobalKey<AdminPlannerTabState>();

  // Id заявок с непрочитанными сообщениями в чате — общий для всех
  // вкладок, живой (Realtime), см.
  // RequestMessageRepository.watchUnreadRequests (по вкладкам).
  final _messageRepository = RequestMessageRepository();
  UnreadRequests _unread = const UnreadRequests();
  StreamSubscription<UnreadRequests>? _unreadSubscription;

  @override
  void initState() {
    super.initState();
    _unreadSubscription = _messageRepository.watchUnreadRequests().listen(
      (unread) {
        if (mounted) setState(() => _unread = unread);
      },
    );
    _loadPendingCount();
  }

  // Сколько регистраций ждёт подтверждения — точка на вкладке "Клиенты".
  int _pendingRegistrations = 0;

  Future<void> _loadPendingCount() async {
    try {
      final pending = await RegistrationRepository().fetchPending();
      if (mounted) setState(() => _pendingRegistrations = pending.length);
    } catch (_) {}
  }

  @override
  void dispose() {
    _unreadSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final titles = [
      l10n.adminHomeActiveTab,
      l10n.plannerTitle,
      l10n.adminHomeDoneTab,
      l10n.adminHomeClientsTab,
      l10n.adminHomeStatsTab,
    ];

    return Scaffold(
      appBar: AppBar(
        title: AppBrandAppBarTitle(subtitle: titles[_tabIndex]),
        actions: [
          const LanguageSwitcher(),
          IconButton(
            onPressed: () async {
              await PushNotificationService.instance.unregisterCurrentDevice();
              await AuthRepository().signOut();
            },
            icon: const Icon(Icons.logout),
            tooltip: l10n.signOutTooltip,
          ),
        ],
      ),
      body: Column(
        children: [
          const WebPushBanner(),
          Expanded(
            child: IndexedStack(
              index: _tabIndex,
              children: [
                _RequestsTab(showActive: true, unreadRequestIds: _unread.all),
                AdminPlannerTab(key: _plannerKey),
                _RequestsTab(showActive: false, unreadRequestIds: _unread.all),
                const _ClientsTab(),
                const AdminStatsTab(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppNavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (index) {
          if (index == _plannerTabIndex && index != _tabIndex) {
            _plannerKey.currentState?.reload();
          }
          _loadPendingCount();
          setState(() => _tabIndex = index);
        },
        destinations: [
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _unread.active.isNotEmpty,
              child: const Icon(Icons.assignment_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: _unread.active.isNotEmpty,
              child: const Icon(Icons.assignment),
            ),
            label: l10n.navActive,
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_view_day_outlined),
            selectedIcon: const Icon(Icons.calendar_view_day),
            label: l10n.plannerTitle,
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _unread.closed.isNotEmpty,
              child: const Icon(Icons.task_alt_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: _unread.closed.isNotEmpty,
              child: const Icon(Icons.task_alt),
            ),
            label: l10n.navDone,
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _pendingRegistrations > 0,
              label: Text('$_pendingRegistrations'),
              child: const Icon(Icons.storefront_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: _pendingRegistrations > 0,
              label: Text('$_pendingRegistrations'),
              child: const Icon(Icons.storefront),
            ),
            label: l10n.adminHomeClientsTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: const Icon(Icons.bar_chart),
            label: l10n.adminHomeStatsTab,
          ),
        ],
      ),
    );
  }
}

/// Показывает либо только активные заявки (новая/согласовано время),
/// либо только закрытые (выполнено/отменено) — в зависимости от
/// [showActive]. Это отдельные вкладки нижней навигации, а не секции
/// одного списка.
class _RequestsTab extends StatefulWidget {
  const _RequestsTab({required this.showActive, required this.unreadRequestIds});

  final bool showActive;
  final Set<String> unreadRequestIds;

  @override
  State<_RequestsTab> createState() => _RequestsTabState();
}

class _RequestsTabState extends State<_RequestsTab> {
  final _repository = ServiceRequestRepository();
  final _searchController = TextEditingController();
  late Future<List<RequestListItem>> _requestsFuture;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _requestsFuture = _repository.fetchAll();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    final future = _repository.fetchAll();
    setState(() => _requestsFuture = future);
    await future;
  }

  Future<void> _openDetail(RequestListItem item) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => AdminRequestDetailScreen(item: item),
      ),
    );
    if (changed == true) _refresh();
  }

  // Поиск только по адресу заведения и телефону клиента, как и просили
  // — не по названию/описанию.
  bool _matchesQuery(RequestListItem item) {
    if (_query.isEmpty) return true;
    final address = item.establishmentAddress?.toLowerCase() ?? '';
    final phone = item.clientPhone?.toLowerCase() ?? '';
    return address.contains(_query) || phone.contains(_query);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: context.l10n.searchByAddressOrPhoneHint,
              prefixIcon: const Icon(Icons.search),
              isDense: true,
            ),
            onChanged: (value) =>
                setState(() => _query = value.trim().toLowerCase()),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<RequestListItem>>(
            future: _requestsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      context.l10n.requestsLoadError(snapshot.error.toString()),
                    ),
                  ),
                );
              }

              final items = (snapshot.data ?? const [])
                  .where((item) => item.request.status.isActive == widget.showActive)
                  .where(_matchesQuery)
                  .toList();

              if (items.isEmpty) {
                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _pendingSection,
                      Padding(
                        padding: const EdgeInsets.all(32),
                        child: Center(
                          child: Text(
                            _query.isNotEmpty
                                ? context.l10n.searchNoResults
                                : widget.showActive
                                    ? context.l10n.noActiveRequests
                                    : context.l10n.noDoneRequests,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _refresh,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  itemBuilder: (context, index) => _RequestCard(
                    item: items[index],
                    hasUnread:
                        widget.unreadRequestIds.contains(items[index].request.id),
                    onTap: () => _openDetail(items[index]),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({
    required this.item,
    required this.hasUnread,
    required this.onTap,
  });

  final RequestListItem item;
  final bool hasUnread;
  final VoidCallback onTap;

  Future<void> _openMaps(BuildContext context) async {
    final address = item.establishmentAddress;
    if (address == null) return;
    final opened = await launchMapsSearch(address);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.mapsOpenError)),
      );
    }
  }

  Future<void> _call(BuildContext context) async {
    final phone = item.clientPhone;
    if (phone == null) return;
    final opened = await launchPhoneCall(phone);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.callError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final request = item.request;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: request.status.color, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (hasUnread) ...[
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                  ],
                  Expanded(
                    child: Text(
                      item.establishmentName,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: request.status.color,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          request.status.label(context),
                          style: const TextStyle(color: Colors.white, fontSize: 11),
                        ),
                      ),
                      if (request.repairCost != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          '${request.repairCost!.toStringAsFixed(2)} Kč',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                            color: colorScheme.primary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(item.clientName, style: Theme.of(context).textTheme.bodySmall),
              if (item.establishmentAddress != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: InkWell(
                    onTap: () => _openMaps(context),
                    borderRadius: BorderRadius.circular(4),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.place_outlined, size: 15, color: colorScheme.primary),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              item.establishmentAddress!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: colorScheme.primary,
                                decoration: TextDecoration.underline,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (item.clientPhone != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: InkWell(
                    onTap: () => _call(context),
                    borderRadius: BorderRadius.circular(4),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.call_outlined, size: 15, color: colorScheme.primary),
                          const SizedBox(width: 4),
                          Text(
                            item.clientPhone!,
                            style: TextStyle(
                              color: colorScheme.primary,
                              decoration: TextDecoration.underline,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 4),
              Text(
                item.equipmentRefs.isEmpty
                    ? request.description
                    : '${item.equipmentRefs.map((e) => e.label(context)).join(', ')} — ${request.description}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 4),
              Text(
                context.l10n.requestCreatedAt(formatCreatedAt(request.createdAt)),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              if (request.scheduledAt != null) ...[
                const SizedBox(height: 4),
                Text(
                  context.l10n
                      .visitLabel(_formatDateTime(request.scheduledAt!)),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ClientsTab extends StatefulWidget {
  const _ClientsTab();

  @override
  State<_ClientsTab> createState() => _ClientsTabState();
}

class _ClientsTabState extends State<_ClientsTab> {
  final _repository = EstablishmentRepository();
  // Ключ пересоздаёт блок новых регистраций при обновлении списка.
  int _pendingReloads = 0;
  final _searchController = TextEditingController();
  late Future<List<Establishment>> _establishmentsFuture;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _establishmentsFuture = _repository.fetchAllForAdmin();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    final future = _repository.fetchAllForAdmin();
    setState(() {
      _establishmentsFuture = future;
      _pendingReloads++;
    });
    await future;
  }

  Widget get _pendingSection => _PendingRegistrations(
        key: ValueKey(_pendingReloads),
        onChanged: _refresh,
      );

  bool _matchesQuery(Establishment establishment) {
    if (_query.isEmpty) return true;
    final address = establishment.address?.toLowerCase() ?? '';
    final phone = establishment.contactPhone?.toLowerCase() ?? '';
    return address.contains(_query) || phone.contains(_query);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: context.l10n.searchByAddressOrPhoneHint,
              prefixIcon: const Icon(Icons.search),
              isDense: true,
            ),
            onChanged: (value) =>
                setState(() => _query = value.trim().toLowerCase()),
          ),
        ),
        Expanded(
          child: FutureBuilder<List<Establishment>>(
            future: _establishmentsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      context.l10n.establishmentsLoadError(
                        snapshot.error.toString(),
                      ),
                    ),
                  ),
                );
              }

              final establishments =
                  (snapshot.data ?? const []).where(_matchesQuery).toList();

              if (establishments.isEmpty) {
                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _pendingSection,
                      Padding(
                        padding: const EdgeInsets.all(32),
                        child: Center(
                          child: Text(
                            _query.isNotEmpty
                                ? context.l10n.searchNoResults
                                : context.l10n.noEstablishments,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _refresh,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: establishments.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) return _pendingSection;
                    final establishment = establishments[index - 1];
                    return _EstablishmentCard(
                      establishment: establishment,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => EstablishmentDetailScreen(
                            establishment: establishment,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _EstablishmentCard extends StatelessWidget {
  const _EstablishmentCard({required this.establishment, required this.onTap});

  final Establishment establishment;
  final VoidCallback onTap;

  Future<void> _call(BuildContext context) async {
    final phone = establishment.contactPhone;
    if (phone == null) return;
    final opened = await launchPhoneCall(phone);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.callError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      establishment.name,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  if (establishment.ico != null)
                    Chip(
                      label: Text('IČO ${establishment.ico}'),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
              if (establishment.address != null) ...[
                const SizedBox(height: 4),
                Text(
                  establishment.address!,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
              if (establishment.contactPhone != null) ...[
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerLeft,
                  child: InkWell(
                    onTap: () => _call(context),
                    borderRadius: BorderRadius.circular(4),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.call, size: 15, color: colorScheme.primary),
                          const SizedBox(width: 4),
                          Text(
                            establishment.contactPhone!,
                            style: TextStyle(
                              color: colorScheme.primary,
                              decoration: TextDecoration.underline,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

String _formatDateTime(DateTime dateTime) {
  final local = dateTime.toLocal();
  final day = local.day.toString().padLeft(2, '0');
  final month = local.month.toString().padLeft(2, '0');
  final hour = local.hour.toString().padLeft(2, '0');
  final minute = local.minute.toString().padLeft(2, '0');
  return '$day.$month, $hour:$minute';
}

/// Дата и время создания заявки: "18.11.2026, 21:40" (по времени телефона).
String formatCreatedAt(DateTime dateTime) {
  final local = dateTime.toLocal();
  String two(int value) => value.toString().padLeft(2, '0');
  return '${two(local.day)}.${two(local.month)}.${local.year}, '
      '${two(local.hour)}:${two(local.minute)}';
}

/// Новые регистрации клиентов, ждущие подтверждения: кто, какое
/// заведение, контакты, кнопки "Подтвердить" / "Отклонить". Пока
/// регистрация не подтверждена, клиент видит экран ожидания.
class _PendingRegistrations extends StatefulWidget {
  const _PendingRegistrations({super.key, required this.onChanged});

  final Future<void> Function() onChanged;

  @override
  State<_PendingRegistrations> createState() => _PendingRegistrationsState();
}

class _PendingRegistrationsState extends State<_PendingRegistrations> {
  final _repository = RegistrationRepository();
  late Future<List<PendingRegistration>> _future = _repository.fetchPending();
  final _busy = <String>{};

  Future<void> _decide(PendingRegistration registration, bool approve) async {
    final l10n = context.l10n;
    if (!approve) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(l10n.rejectRegistrationConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.technicianCancelButton),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.rejectButton),
            ),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }

    setState(() => _busy.add(registration.profileId));
    try {
      if (approve) {
        await _repository.approve(registration.profileId);
      } else {
        await _repository.reject(registration.profileId);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(approve ? l10n.registrationApprovedSnack : l10n.registrationRejectedSnack),
      ));
      setState(() => _future = _repository.fetchPending());
      await widget.onChanged();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.registrationActionError)),
      );
    } finally {
      if (mounted) setState(() => _busy.remove(registration.profileId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return FutureBuilder<List<PendingRegistration>>(
      future: _future,
      builder: (context, snapshot) {
        final pending = snapshot.data ?? const [];
        if (pending.isEmpty) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8, left: 4),
                child: Text(
                  '${l10n.pendingRegistrationsTitle} · ${pending.length}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.secondary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              for (final registration in pending)
                Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: theme.colorScheme.secondary, width: 1.5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          registration.establishmentName ?? '—',
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        if (registration.establishmentIco != null)
                          Text('IČO: ${registration.establishmentIco}', style: theme.textTheme.bodySmall),
                        if (registration.establishmentAddress != null)
                          Text(registration.establishmentAddress!, style: theme.textTheme.bodySmall),
                        const SizedBox(height: 6),
                        Text(
                          [
                            if (registration.fullName != null) registration.fullName!,
                            if (registration.email != null) registration.email!,
                            if (registration.phone != null) registration.phone!,
                          ].join(' · '),
                          style: theme.textTheme.bodyMedium,
                        ),
                        Text(
                          l10n.requestCreatedAt(formatCreatedAt(registration.createdAt)),
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton(
                                onPressed: _busy.contains(registration.profileId)
                                    ? null
                                    : () => _decide(registration, true),
                                child: Text(l10n.approveButton),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: _busy.contains(registration.profileId)
                                    ? null
                                    : () => _decide(registration, false),
                                child: Text(l10n.rejectButton),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
