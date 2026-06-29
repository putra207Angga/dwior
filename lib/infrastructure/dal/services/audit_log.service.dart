import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class AuditLogService extends GetxService {
  final List<Map<String, dynamic>> _logs = [];

  void logAction({
    required String userId,
    required String action,
    required String module,
    Map<String, dynamic>? metadata,
  }) {
    final log = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'userId': userId,
      'action': action,
      'module': module,
      'metadata': metadata ?? {},
      'timestamp': DateTime.now().toIso8601String(),
      'ipAddress': '0.0.0.0', // Get from device
      'deviceInfo': 'Flutter App', // Get from device_info_plus
    };

    _logs.add(log);
    _saveToPersistence(log);

    // If critical action, send to cloud immediately
    if (_isCriticalAction(action)) {
      _sendToCloud(log);
    }
  }

  bool _isCriticalAction(String action) {
    const criticalActions = [
      'DELETE_TRANSACTION',
      'MODIFY_PRICE',
      'DELETE_PRODUCT',
      'CHANGE_PERMISSIONS',
      'EXPORT_DATA',
    ];
    return criticalActions.contains(action);
  }

  Future<void> _saveToPersistence(Map<String, dynamic> log) async {
    // Save to Hive or SQLite
    debugPrint('Saving audit log: ${log['action']}');
  }

  Future<void> _sendToCloud(Map<String, dynamic> log) async {
    // Send to Firebase/Supabase
    debugPrint('Sending critical audit log to cloud: ${log['action']}');
  }

  List<Map<String, dynamic>> getLogs({
    String? userId,
    String? module,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    var filtered = _logs;

    if (userId != null) {
      filtered = filtered.where((log) => log['userId'] == userId).toList();
    }

    if (module != null) {
      filtered = filtered.where((log) => log['module'] == module).toList();
    }

    if (startDate != null) {
      filtered = filtered.where((log) {
        final timestamp = DateTime.parse(log['timestamp']);
        return timestamp.isAfter(startDate);
      }).toList();
    }

    if (endDate != null) {
      filtered = filtered.where((log) {
        final timestamp = DateTime.parse(log['timestamp']);
        return timestamp.isBefore(endDate);
      }).toList();
    }

    return filtered;
  }
}
