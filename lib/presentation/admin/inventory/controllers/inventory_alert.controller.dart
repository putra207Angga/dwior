import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class InventoryAlertController extends GetxController {
  final alerts = <InventoryAlert>[].obs;
  final showResolvedAlerts = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadAlerts();
  }

  void _loadAlerts() {
    // Mock data - in production, load from Hive and check actual inventory
    alerts.value = [
      InventoryAlert(
        id: '1',
        productId: '1',
        productName: 'Nasi Putih',
        currentStock: 5,
        minimumStock: 20,
        unit: 'kg',
        severity: AlertSeverity.critical,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      InventoryAlert(
        id: '2',
        productId: '2',
        productName: 'Ayam Fillet',
        currentStock: 8,
        minimumStock: 15,
        unit: 'kg',
        severity: AlertSeverity.high,
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      InventoryAlert(
        id: '3',
        productId: '3',
        productName: 'Mie Kuning',
        currentStock: 12,
        minimumStock: 20,
        unit: 'kg',
        severity: AlertSeverity.medium,
        createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      ),
      InventoryAlert(
        id: '4',
        productId: '4',
        productName: 'Sayuran Mix',
        currentStock: 18,
        minimumStock: 25,
        unit: 'kg',
        severity: AlertSeverity.low,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }

  List<InventoryAlert> get activeAlerts {
    return alerts.where((alert) => !alert.isResolved).toList()
      ..sort((a, b) => b.severity.index.compareTo(a.severity.index));
  }

  List<InventoryAlert> get resolvedAlerts {
    return alerts.where((alert) => alert.isResolved).toList()
      ..sort((a, b) => b.resolvedAt!.compareTo(a.resolvedAt!));
  }

  List<InventoryAlert> get displayedAlerts {
    return showResolvedAlerts.value ? resolvedAlerts : activeAlerts;
  }

  int get criticalCount {
    return activeAlerts
        .where((a) => a.severity == AlertSeverity.critical)
        .length;
  }

  int get highCount {
    return activeAlerts.where((a) => a.severity == AlertSeverity.high).length;
  }

  int get mediumCount {
    return activeAlerts.where((a) => a.severity == AlertSeverity.medium).length;
  }

  void resolveAlert(InventoryAlert alert) {
    final index = alerts.indexWhere((a) => a.id == alert.id);
    if (index != -1) {
      alert.isResolved = true;
      alert.resolvedAt = DateTime.now();
      alerts[index] = alert;
      alerts.refresh();
      HapticFeedback.mediumImpact();
      Get.snackbar(
        'Berhasil!',
        'Alert telah diselesaikan',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void toggleShowResolved() {
    showResolvedAlerts.value = !showResolvedAlerts.value;
    HapticFeedback.lightImpact();
  }
}
