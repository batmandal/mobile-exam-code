import 'package:cargo_app/data/local/app_database.dart';
import 'package:cargo_app/data/local/parcel_dao.dart';
import 'package:cargo_app/data/local/user_dao.dart';
import 'package:cargo_app/models/app_user.dart';
import 'package:cargo_app/models/parcel_status.dart';
import 'package:cargo_app/models/user_role.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'helpers/fake_auth_repository.dart';
import 'helpers/test_parcels.dart';

void main() {
  late Database database;
  late ParcelDao parcelDao;

  setUp(() async {
    sqfliteFfiInit();
    database = await openAppDatabase(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
    parcelDao = ParcelDao(database);
    final userDao = UserDao(database);
    await userDao.save(testCustomer);
    await userDao.save(
      const AppUser(
        id: 'customer-2',
        name: 'Сараа',
        phone: '88001122',
        role: UserRole.customer,
      ),
    );
  });

  tearDown(() => database.close());

  test('ачааг эзний нэр, утас, түүхтэй нь уншина', () async {
    await parcelDao.save(buildParcel(status: ParcelStatus.atWarehouse));
    final parcel = (await parcelDao.findAll()).single;
    expect(parcel.ownerName, 'Бат');
    expect(parcel.ownerPhone, '99112233');
    expect(parcel.history.keys, [
      ParcelStatus.registered,
      ParcelStatus.atWarehouse,
    ]);
  });

  test('хэрэглэгч зөвхөн өөрийн ачааг уншина', () async {
    await parcelDao.save(buildParcel());
    await parcelDao.save(
      buildParcel(trackCode: 'OTHER12345', ownerId: 'customer-2'),
    );
    final own = await parcelDao.findAll(ownerId: 'customer-2');
    expect(own.single.trackCode, 'OTHER12345');
    expect(await parcelDao.findAll(), hasLength(2));
  });

  test('түүх бичигдэхгүй бол төлөв ч өөрчлөгдөхгүй', () async {
    await parcelDao.save(buildParcel());
    await database.execute('DROP TABLE status_history');
    await expectLater(
      parcelDao.save(buildParcel(status: ParcelStatus.atWarehouse)),
      throwsA(isA<DatabaseException>()),
    );
    final row = (await database.query('parcels')).single;
    expect(row['status'], 'registered');
  });

  test('эзэнгүй ачаа хадгалагдахгүй', () {
    expect(
      parcelDao.save(buildParcel(ownerId: 'none')),
      throwsA(isA<DatabaseException>()),
    );
  });

  test('ачаа устгахад түүх нь хамт устна', () async {
    await parcelDao.save(buildParcel());
    await parcelDao.delete('TRACK12345');
    expect(await database.query('status_history'), isEmpty);
  });

  test('replaceAll серверээс устсан ачааг арилгана', () async {
    await parcelDao.save(buildParcel());
    await parcelDao.replaceAll([
      buildParcel(trackCode: 'NEWCODE123'),
    ], ownerId: testCustomer.id);
    final parcels = await parcelDao.findAll();
    expect(parcels.single.trackCode, 'NEWCODE123');
  });
}
