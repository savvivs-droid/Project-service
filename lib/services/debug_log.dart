import 'package:flutter/foundation.dart';

import 'supabase_service.dart';

/// Журнал отладки в таблицу debug_events (см. миграцию 0008): шаги,
/// которые иначе не увидеть с телефона пользователя. Ошибки записи
/// молча игнорируются; до входа в аккаунт события копятся в памяти.
class DebugLog {
  DebugLog._();

  /// Запись в базу включается на время расследования проблем (например,
  /// переход по нажатию на push на iPhone). Сейчас выключена — пишутся
  /// только ошибки (события с "error" в названии).
  static const bool enabled = false;

  static final _pending = <Map<String, String?>>[];

  static void event(String name, [String? details]) {
    debugPrint('[debug] $name ${details ?? ''}');
    if (!enabled && !name.contains('error')) return;
    _pending.add({'event': name, 'details': details});
    if (_pending.length > 50) _pending.removeAt(0);
    _flush();
  }

  static bool _flushing = false;

  static Future<void> _flush() async {
    if (_flushing) return;
    final client = SupabaseService.client;
    if (client.auth.currentSession == null) return;
    _flushing = true;
    try {
      while (_pending.isNotEmpty) {
        final batch = List.of(_pending);
        _pending.clear();
        await client.from('debug_events').insert(batch);
      }
    } catch (_) {
      // Не удалось — не страшно, это только отладка.
    } finally {
      _flushing = false;
    }
  }
}
