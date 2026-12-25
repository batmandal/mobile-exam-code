import 'package:sqflite/sqflite.dart';

import '../../models/parcel.dart';
import 'parcel_rows.dart';

class ParcelDao {
  ParcelDao(this._database);

  final Database _database;

  Future<List<Parcel>> findAll({String? ownerId}) async {
    final parcelRows = await _database.rawQuery(
      '''
      SELECT parcels.*, users.name AS owner_name, users.phone AS owner_phone
      FROM parcels JOIN users ON users.id = parcels.owner_id
      ${ownerId == null ? '' : 'WHERE parcels.owner_id = ?'}
      ORDER BY parcels.created_at DESC
      ''',
      [?ownerId],
    );
    final historyRows = await _database.query('status_history');
    return parcelsFromRows(parcelRows, historyRows);
  }

  Future<void> save(Parcel parcel) {
    return _database.transaction((transaction) => _write(transaction, parcel));
  }

  Future<void> replaceAll(List<Parcel> parcels, {String? ownerId}) {
    return _database.transaction((transaction) async {
      await transaction.delete(
        'parcels',
        where: ownerId == null ? null : 'owner_id = ?',
        whereArgs: ownerId == null ? null : [ownerId],
      );
      for (final parcel in parcels) {
        await _write(transaction, parcel);
      }
    });
  }

  Future<void> delete(String trackCode) async {
    await _database.delete(
      'parcels',
      where: 'track_code = ?',
      whereArgs: [trackCode],
    );
  }

  Future<void> _write(Transaction transaction, Parcel parcel) async {
    await transaction.insert(
      'parcels',
      parcelToRow(parcel),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    for (final historyRow in historyToRows(parcel)) {
      await transaction.insert('status_history', historyRow);
    }
  }
}
