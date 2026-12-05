import 'package:supabase_flutter/supabase_flutter.dart';

import 'supabase_service.dart';

/// Регистрация клиента, ждущая подтверждения администратора.
class PendingRegistration {
  const PendingRegistration({
    required this.profileId,
    required this.createdAt,
    this.fullName,
    this.phone,
    this.email,
    this.establishmentName,
    this.establishmentAddress,
    this.establishmentIco,
    this.establishmentPhone,
  });

  final String profileId;
  final DateTime createdAt;
  final String? fullName;
  final String? phone;
  final String? email;
  final String? establishmentName;
  final String? establishmentAddress;
  final String? establishmentIco;
  final String? establishmentPhone;

  factory PendingRegistration.fromJson(Map<String, dynamic> json) {
    return PendingRegistration(
      profileId: json['id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      establishmentName: json['establishment_name'] as String?,
      establishmentAddress: json['establishment_address'] as String?,
      establishmentIco: json['establishment_ico'] as String?,
      establishmentPhone: json['establishment_phone'] as String?,
    );
  }
}

/// Подтверждение регистраций клиентов (см. миграцию 0009).
class RegistrationRepository {
  final SupabaseClient _client = SupabaseService.client;

  Future<List<PendingRegistration>> fetchPending() async {
    final data = await _client.rpc('pending_registrations');
    return (data as List<dynamic>)
        .map((row) => PendingRegistration.fromJson(row as Map<String, dynamic>))
        .toList();
  }

  Future<void> approve(String profileId) async {
    await _client.rpc('set_registration_status',
        params: {'p_profile_id': profileId, 'p_status': 'approved'});
  }

  Future<void> reject(String profileId) async {
    await _client.rpc('set_registration_status',
        params: {'p_profile_id': profileId, 'p_status': 'rejected'});
  }
}
