import 'app_database_stub.dart' if (dart.library.io) 'app_database_io.dart';

abstract class AppDatabase {
  Future<void> initialize();
  Future<Map<String, dynamic>?> loadState();
  Future<void> saveState(Map<String, dynamic> state);
}

AppDatabase createAppDatabase() => createPlatformDatabase();
