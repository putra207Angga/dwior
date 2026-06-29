import 'dart:convert';
import 'dart:io';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';

class BackupService {
  static const List<String> _boxesToBackup = [
    'products',
    'transactions',
    'customers',
    'inventory',
    'employees',
    'settings',
    'suppliers',
    'branches',
  ];

  Future<String> createBackup() async {
    final Map<String, dynamic> allData = {};

    for (var boxName in _boxesToBackup) {
      final box = await Hive.openBox(boxName);
      allData[boxName] = box.values.toList();
    }

    final jsonString = jsonEncode(allData);
    final directory = await getApplicationDocumentsDirectory();
    final fileName =
        'backup_${DateFormat('yyyyMMdd_HHmmss').format(DateTime.now())}.json';
    final file = File('${directory.path}/$fileName');

    await file.writeAsString(jsonString);
    return file.path;
  }

  Future<void> restoreBackup(String filePath) async {
    final file = File(filePath);
    if (!await file.exists()) throw Exception('Backup file not found');

    final jsonString = await file.readAsString();
    final Map<String, dynamic> allData = jsonDecode(jsonString);

    for (var entry in allData.entries) {
      final boxName = entry.key;
      final List<dynamic> items = entry.value;

      final box = await Hive.openBox(boxName);
      await box.clear();
      await box.addAll(items);
    }
  }

  Future<List<File>> getBackupList() async {
    final directory = await getApplicationDocumentsDirectory();
    final entities = await directory.list().toList();
    return entities
        .whereType<File>()
        .where(
          (file) =>
              file.path.contains('backup_') && file.path.endsWith('.json'),
        )
        .toList()
      ..sort((a, b) => b.path.compareTo(a.path));
  }
}
