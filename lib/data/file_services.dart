import 'file_services_stub.dart' if (dart.library.io) 'file_services_io.dart';

abstract class FileServices {
  Future<String> createBackup(Map<String, dynamic> state);
  Future<List<String>> listBackups();
  Future<Map<String, dynamic>?> restoreBackup(String path);
  Future<Map<String, dynamic>?> restoreLatestBackup();
  Future<String> deviceCode();
  Future<String> exportReport({
    required String format,
    required Map<String, dynamic> state,
  });
}

FileServices createFileServices() => createPlatformFileServices();
