import '../core/constants/user_role.dart';

/// Профиль пользователя — расширение стандартной таблицы auth.users
/// Supabase дополнительными полями (имя, телефон, роль, заведение).
class Profile {
  final String id;
  final String? fullName;
  final String? phone;
  final UserRole role;
  final String? establishmentId;
  final DateTime createdAt;

  /// Подтверждение регистрации администратором: 'pending' | 'approved' |
  /// 'rejected'. Клиент попадает в личный кабинет только после approved.
  final String approvalStatus;

  bool get isApproved => approvalStatus == 'approved';

  const Profile({
    required this.id,
    required this.role,
    required this.createdAt,
    this.fullName,
    this.phone,
    this.establishmentId,
    this.approvalStatus = 'approved',
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id'] as String,
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String?,
      role: UserRoleX.fromValue(json['role'] as String),
      establishmentId: json['establishment_id'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      approvalStatus: json['approval_status'] as String? ?? 'approved',
    );
  }
}
