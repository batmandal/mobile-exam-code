import 'package:sqflite/sqflite.dart';

import '../../models/app_user.dart';

class UserDao {
  UserDao(this._database);

  final Database _database;

  Future<AppUser?> findById(String id) async {
    final rows = await _database.query(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
    return rows.isEmpty ? null : AppUser.fromMap(rows.single);
  }

  Future<void> save(AppUser user) {
    return _database.transaction((transaction) async {
      final updatedCount = await transaction.update(
        'users',
        user.toMap(),
        where: 'id = ?',
        whereArgs: [user.id],
      );
      if (updatedCount == 0) await transaction.insert('users', user.toMap());
    });
  }
}
