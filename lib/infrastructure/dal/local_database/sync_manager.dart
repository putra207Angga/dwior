import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dwior/infrastructure/dal/local_database/hive_service.dart';

class SyncManager extends GetxService {
  final isOnline = false.obs;
  final isSyncing = false.obs;
  final pendingSync = 0.obs;
  final lastSyncTime = Rx<DateTime?>(null);

  final HiveService _hiveService = HiveService.instance;
  final Connectivity _connectivity = Connectivity();

  @override
  void onInit() {
    super.onInit();
    _checkInitialConnectivity();
    _monitorConnectivity();
    _updatePendingCount();
  }

  Future<void> _checkInitialConnectivity() async {
    final result = await _connectivity.checkConnectivity();
    isOnline.value = result.first != ConnectivityResult.none;

    if (isOnline.value) {
      syncNow();
    }
  }

  void _monitorConnectivity() {
    _connectivity.onConnectivityChanged.listen((results) {
      final wasOffline = !isOnline.value;
      isOnline.value = results.first != ConnectivityResult.none;

      // Auto-sync when coming back online
      if (wasOffline && isOnline.value && pendingSync.value > 0) {
        syncNow();
      }
    });
  }

  void _updatePendingCount() {
    pendingSync.value = _hiveService.getPendingOrders().length;
  }

  Future<void> syncNow() async {
    if (isSyncing.value || !isOnline.value) return;

    isSyncing.value = true;

    try {
      await _syncPendingOrders();
      lastSyncTime.value = DateTime.now();
      _updatePendingCount();
    } catch (e) {
      debugPrint('Sync failed: $e');
    } finally {
      isSyncing.value = false;
    }
  }

  Future<void> _syncPendingOrders() async {
    final pendingOrders = _hiveService.getPendingOrders();

    for (final entry in pendingOrders) {
      try {
        // Simulate API call to sync order
        // In real implementation, call OrderService to post order
        await Future.delayed(const Duration(milliseconds: 500));

        // If successful, remove from queue
        await _hiveService.clearPendingOrder(entry.key);
      } catch (e) {
        debugPrint('Failed to sync order ${entry.key}: $e');
        // Keep in queue for retry
      }
    }
  }

  Future<void> queueOrderForSync(Map<String, dynamic> orderData) async {
    await _hiveService.queueOrder(orderData);
    _updatePendingCount();

    // Try to sync immediately if online
    if (isOnline.value) {
      syncNow();
    }
  }
}
