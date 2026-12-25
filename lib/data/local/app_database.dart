import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'database_schema.dart';

Future<Database> openAppDatabase({
  DatabaseFactory? factory,
  String? path,
}) async {
  final selectedFactory = factory ?? databaseFactory;
  final databasePath =
      path ?? join(await selectedFactory.getDatabasesPath(), 'cargo.db');

  return selectedFactory.openDatabase(
    databasePath,
    options: OpenDatabaseOptions(
      version: 2,
      onConfigure: (database) => database.execute('PRAGMA foreign_keys = ON'),
      onCreate: _createTables,
      onUpgrade: _recreateTables,
    ),
  );
}

Future<void> _createTables(Database database, int version) async {
  await database.execute(createUsersTable);
  await database.execute(createParcelsTable);
  await database.execute(createStatusHistoryTable);
  await database.execute(createParcelOwnerIndex);
}

Future<void> _recreateTables(
  Database database,
  int oldVersion,
  int newVersion,
) async {
  await database.execute('DROP TABLE IF EXISTS status_history');
  await database.execute('DROP TABLE IF EXISTS parcels');
  await database.execute('DROP TABLE IF EXISTS users');
  await _createTables(database, newVersion);
}
