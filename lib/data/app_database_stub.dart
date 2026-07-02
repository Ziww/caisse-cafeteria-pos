import 'app_database.dart';

AppDatabase createPlatformDatabase() => _MemoryDatabase();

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
