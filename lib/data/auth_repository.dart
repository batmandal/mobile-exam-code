import '../models/app_user.dart';

abstract interface class AuthRepository {
  Future<AppUser?> restoreSession();

  Future<AppUser> signIn({required String phone, required String password});

  Future<AppUser> register({
    required String name,
    required String phone,
    required String password,
  });

  Future<void> signOut();
}
