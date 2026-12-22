import 'package:cargo_app/data/local/app_database.dart';
import 'package:cargo_app/models/app_user.dart';
import 'package:cargo_app/models/parcel.dart';
import 'package:cargo_app/models/parcel_status.dart';
import 'package:cargo_app/models/status_change.dart';
import 'package:cargo_app/models/user_role.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  late Database database;

  const customer = AppUser(
    id: 'user-1',
    name: 'Бат',
    phone: '99112233',
    role: UserRole.customer,
  );

  Parcel buildParcel({String id = 'parcel-1', String ownerId = 'user-1'}) {
    return Parcel(
      id: id,
      ownerId: ownerId,
      trackCode: 'TRACK12345',
      description: 'Гутал',
      status: ParcelStatus.registered,
      createdAt: DateTime(2026, 12, 22),
    );
  }

  setUp(() async {
    sqfliteFfiInit();
    database = await openAppDatabase(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
    await database.insert('users', {
      ...customer.toMap(),
      'password_hash': 'hash',
      'password_salt': 'salt',
    });
  });

  tearDown(() => database.close());

  test('хадгалсан ачаа буцаад ижил уншигдана', () async {
    await database.insert('parcels', buildParcel().toMap());
    final rows = await database.query('parcels');
    expect(Parcel.fromMap(rows.single).toMap(), buildParcel().toMap());
  });

  test('трак код давхардвал алдаа өгнө', () async {
    await database.insert('parcels', buildParcel().toMap());
    expect(
      () => database.insert('parcels', buildParcel(id: 'parcel-2').toMap()),
      throwsA(isA<DatabaseException>()),
    );
  });

  test('байхгүй эзэнтэй ачаа хадгалагдахгүй', () async {
    expect(
      () => database.insert('parcels', buildParcel(ownerId: 'none').toMap()),
      throwsA(isA<DatabaseException>()),
    );
  });

  test('ачаа устгахад түүх нь хамт устна', () async {
    await database.insert('parcels', buildParcel().toMap());
    final change = StatusChange(
      parcelId: 'parcel-1',
      status: ParcelStatus.registered,
      changedAt: DateTime(2026, 12, 22),
    );
    await database.insert('status_history', change.toMap());
    await database.delete('parcels', where: 'id = ?', whereArgs: ['parcel-1']);
    expect(await database.query('status_history'), isEmpty);
  });
}
