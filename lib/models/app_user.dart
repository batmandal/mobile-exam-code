import 'user_role.dart';

class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
  });

  final String id;
  final String name;
  final String phone;
  final UserRole role;

  bool get isAdmin => role == UserRole.admin;

  factory AppUser.fromMap(Map<String, Object?> map) {
    return AppUser(
      id: map['id'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String,
      role: UserRole.values.byName(map['role'] as String),
    );
  }

  Map<String, Object?> toMap() {
    return {'id': id, 'name': name, 'phone': phone, 'role': role.name};
  }
}
