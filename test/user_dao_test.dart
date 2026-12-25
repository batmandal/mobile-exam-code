import 'package:cargo_app/data/local/app_database.dart';
import 'package:cargo_app/data/local/user_dao.dart';
import 'package:cargo_app/models/app_user.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'helpers/fake_auth_repository.dart';

void main() {
  test('хэрэглэгчийг хадгалж, дахин хадгалахад шинэчилнэ', () async {
    sqfliteFfiInit();
    final database = await openAppDatabase(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
    addTearDown(database.close);
    final userDao = UserDao(database);

    await userDao.save(testCustomer);
    await userDao.save(
      AppUser.fromMap({...testCustomer.toMap(), 'name': 'Болд'}),
    );

    expect((await userDao.findById(testCustomer.id))?.name, 'Болд');
    expect(await userDao.findById('none'), isNull);
  });
}
