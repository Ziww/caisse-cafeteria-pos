import 'dart:convert';
import 'dart:io';

import 'package:excel/excel.dart';
import 'package:path/path.dart' as p;
import 'package:pdf/widgets.dart' as pw;

import 'file_services.dart';

FileServices createPlatformFileServices() => _DesktopFileServices();

class _DesktopFileServices implements FileServices {
  Directory get _dataDir => Directory(p.join(Directory.current.path, 'data'));

  @override
  Future<String> createBackup(Map<String, dynamic> state) async {
    final dir = Directory(p.join(_dataDir.path, 'backups'));
    await dir.create(recursive: true);
    final file = File(p.join(dir.path, 'backup_${_timestamp()}.json'));
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(state),
      flush: true,
    );
    return file.path;
  }

  @override
  Future<List<String>> listBackups() async {
    final dir = Directory(p.join(_dataDir.path, 'backups'));
    if (!await dir.exists()) return [];
    final files = await dir
        .list()
        .where((entity) => entity is File && entity.path.endsWith('.json'))
        .cast<File>()
        .toList();
    files.sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
    return files.map((file) => file.path).toList();
  }

  @override
  Future<Map<String, dynamic>?> restoreBackup(String path) async {
    final file = File(path);
    if (!await file.exists()) return null;
    return jsonDecode(await file.readAsString()) as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>?> restoreLatestBackup() async {
    final files = await listBackups();
    if (files.isEmpty) return null;
    return restoreBackup(files.first);
  }

  @override
  Future<String> deviceCode() async {
    final raw = [
      Platform.localHostname,
      Platform.environment['COMPUTERNAME'] ?? '',
      Platform.operatingSystem,
    ].join('|');
    return _stableCode(raw);
  }

  @override
  Future<String> exportReport({
    required String format,
    required Map<String, dynamic> state,
  }) async {
    final dir = Directory(p.join(_dataDir.path, 'exports'));
    await dir.create(recursive: true);
    final normalized = format.toLowerCase();
    if (normalized == 'pdf') return _exportPdf(dir, state);
    if (normalized == 'excel') return _exportExcel(dir, state);
    return _exportCsv(dir, state);
  }

  Future<String> _exportCsv(Directory dir, Map<String, dynamic> state) async {
    final file = File(p.join(dir.path, 'rapport_${_timestamp()}.csv'));
    final buffer = StringBuffer('id,date,caissier,paiement,total,articles\n');
    for (final sale in _sales(state)) {
      final lines = (sale['lines'] as List<dynamic>? ?? [])
          .map((line) => '${line['quantity']}x ${line['productName']}')
          .join(' | ');
      buffer.writeln(
        [
          sale['id'],
          sale['createdAt'],
          sale['cashierName'],
          sale['paymentMethod'],
          sale['total'],
          lines,
        ].map(_csv).join(','),
      );
    }
    await file.writeAsString(buffer.toString(), flush: true);
    return file.path;
  }

  Future<String> _exportExcel(Directory dir, Map<String, dynamic> state) async {
    final excel = Excel.createExcel();
    final sheet = excel['Ventes'];
    sheet.appendRow([
      TextCellValue('ID'),
      TextCellValue('Date'),
      TextCellValue('Caissier'),
      TextCellValue('Paiement'),
      TextCellValue('Total'),
      TextCellValue('Articles'),
    ]);
    for (final sale in _sales(state)) {
      final lines = (sale['lines'] as List<dynamic>? ?? [])
          .map((line) => '${line['quantity']}x ${line['productName']}')
          .join(' | ');
      sheet.appendRow([
        TextCellValue('${sale['id'] ?? ''}'),
        TextCellValue('${sale['createdAt'] ?? ''}'),
        TextCellValue('${sale['cashierName'] ?? ''}'),
        TextCellValue('${sale['paymentMethod'] ?? ''}'),
        DoubleCellValue((sale['total'] as num? ?? 0).toDouble()),
        TextCellValue(lines),
      ]);
    }
    excel.delete('Sheet1');
    final file = File(p.join(dir.path, 'rapport_${_timestamp()}.xlsx'));
    await file.writeAsBytes(excel.encode() ?? [], flush: true);
    return file.path;
  }

  Future<String> _exportPdf(Directory dir, Map<String, dynamic> state) async {
    final doc = pw.Document();
    final sales = _sales(state);
    final total = sales.fold<double>(
      0,
      (sum, sale) => sum + (sale['total'] as num? ?? 0).toDouble(),
    );
    final settings = state['settings'] as Map<String, dynamic>? ?? {};
    doc.addPage(
      pw.MultiPage(
        build: (context) => [
          pw.Text(
            '${settings['shopName'] ?? 'Caisse Cafeteria'}',
            style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.Text('Rapport des ventes'),
          pw.Text('Total: ${total.toStringAsFixed(2)} TND'),
          pw.Text('Commandes: ${sales.length}'),
          pw.SizedBox(height: 18),
          pw.TableHelper.fromTextArray(
            headers: ['ID', 'Date', 'Caissier', 'Paiement', 'Total'],
            data: [
              for (final sale in sales)
                [
                  sale['id'] ?? '',
                  sale['createdAt'] ?? '',
                  sale['cashierName'] ?? '',
                  sale['paymentMethod'] ?? '',
                  '${sale['total'] ?? 0} TND',
                ],
            ],
          ),
        ],
      ),
    );
    final file = File(p.join(dir.path, 'rapport_${_timestamp()}.pdf'));
    await file.writeAsBytes(await doc.save(), flush: true);
    return file.path;
  }

  List<Map<String, dynamic>> _sales(Map<String, dynamic> state) {
    return (state['sales'] as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>()
        .where((sale) => sale['canceled'] != true)
        .toList();
  }

  String _timestamp() {
    return DateTime.now()
        .toIso8601String()
        .replaceAll(':', '-')
        .replaceAll('.', '-');
  }

  String _csv(Object? value) {
    final text = '$value'.replaceAll('"', '""');
    return '"$text"';
  }

  String _stableCode(String value) {
    var hash = 2166136261;
    for (final unit in value.codeUnits) {
      hash ^= unit;
      hash = (hash * 16777619) & 0xffffffff;
    }
    return hash.toRadixString(16).toUpperCase().padLeft(8, '0');
  }
}
