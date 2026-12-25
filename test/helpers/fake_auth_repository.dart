import 'package:cargo_app/core/app_exception.dart';
import 'package:cargo_app/data/auth_repository.dart';
import 'package:cargo_app/models/app_user.dart';
import 'package:cargo_app/models/user_role.dart';

const testCustomer = AppUser(
  id: 'customer-1',
  name: 'Бат',
  phone: '99112233',
  role: UserRole.customer,
);

const testAdmin = AppUser(
  id: 'admin-1',
  name: 'Админ',
  phone: '90000000',
  role: UserRole.admin,
);

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.savedUser});

  static const correctPassword = 'secret1';

  AppUser? savedUser;

  @override
  Future<AppUser?> restoreSession() async => savedUser;

  @override
  Future<AppUser> signIn({
    required String phone,
    required String password,
  }) async {
    if (password != correctPassword) {
      throw const AppException('Утас эсвэл нууц үг буруу');
    }
    return savedUser = phone == testAdmin.phone ? testAdmin : testCustomer;
  }

  @override
  Future<AppUser> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    if (phone == testCustomer.phone) {
      throw const AppException('Энэ утас бүртгэлтэй байна');
    }
    return savedUser = AppUser(
      id: 'new-user',
      name: name,
      phone: phone,
      role: UserRole.customer,
    );
  }

  @override
  Future<void> signOut() async => savedUser = null;
}
