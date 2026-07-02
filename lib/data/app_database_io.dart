import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'app_database.dart';

AppDatabase createPlatformDatabase() {
  if (Platform.executable.toLowerCase().contains('flutter_tester')) {
    return _MemoryDatabase();
  }
  return _SqliteDatabase();
}

class _MemoryDatabase implements AppDatabase {
  Map<String, dynamic>? _state;

  @override
  Future<void> initialize() async {}

  @override
  Future<Map<String, dynamic>?> loadState() async => _state;

  @override
  Future<void> saveState(Map<String, dynamic> state) async {
    _state = Map<String, dynamic>.from(state);
  }
}

class _SqliteDatabase implements AppDatabase {
  Database? _db;

  @override
  Future<void> initialize() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    final dbPath = p.join(
      Directory.current.path,
      'data',
      'caisse_cafeteria.db',
    );
    await Directory(p.dirname(dbPath)).create(recursive: true);

    _db = await databaseFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
        version: 2,
        onCreate: _createSchema,
        onUpgrade: _upgradeSchema,
      ),
    );
  }

  Future<void> _createSchema(Database db, int version) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS app_state (
        id INTEGER PRIMARY KEY CHECK (id = 1),
        payload TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS schema_meta (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');
    await _setSchemaVersion(db, version);
  }

  Future<void> _upgradeSchema(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS schema_meta (
          key TEXT PRIMARY KEY,
          value TEXT NOT NULL,
          updated_at TEXT NOT NULL
        )
      ''');
    }
    await _setSchemaVersion(db, newVersion);
  }

  Future<void> _setSchemaVersion(Database db, int version) async {
    await db.insert('schema_meta', {
      'key': 'schema_version',
      'value': '$version',
      'updated_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<Map<String, dynamic>?> loadState() async {
    final rows = await _database.query(
      'app_state',
      where: 'id = ?',
      whereArgs: [1],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return jsonDecode(rows.first['payload'] as String) as Map<String, dynamic>;
  }

  @override
  Future<void> saveState(Map<String, dynamic> state) async {
    await _database.insert('app_state', {
      'id': 1,
      'payload': jsonEncode(state),
      'updated_at': DateTime.now().toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Database get _database {
    final db = _db;
    if (db == null) {
      throw StateError('Database has not been initialized');
    }
    return db;
  }
}
