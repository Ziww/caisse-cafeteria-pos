import 'file_services.dart';

FileServices createPlatformFileServices() => _UnsupportedFileServices();

class _UnsupportedFileServices implements FileServices {
  @override
  Future<String> createBackup(Map<String, dynamic> state) async {
    return 'Backup disponible dans l’application Windows uniquement';
  }

  @override
  Future<List<String>> listBackups() async => [];

  @override
  Future<Map<String, dynamic>?> restoreBackup(String path) async => null;

  @override
  Future<String> exportReport({
    required String format,
    required Map<String, dynamic> state,
  }) async {
    return 'Export $format disponible dans l’application Windows uniquement';
  }

  @override
  Future<Map<String, dynamic>?> restoreLatestBackup() async => null;

  @override
  Future<String> deviceCode() async => 'PREVIEW';
}
