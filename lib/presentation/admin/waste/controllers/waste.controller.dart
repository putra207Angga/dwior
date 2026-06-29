import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class WasteController extends GetxController {
  final wasteRecords = <Waste>[].obs;
  final selectedDate = DateTime.now().obs;

  @override
  void onInit() {
    super.onInit();
    _loadWasteRecords();
  }

  void _loadWasteRecords() {
    // Mock data - in production, load from Hive
    wasteRecords.value = [
      Waste(
        id: '1',
        productId: '1',
        productName: 'Nasi Putih',
        quantity: 2,
        unit: 'kg',
        type: WasteType.spoilage,
        estimatedCost: 24000,
        recordedAt: DateTime.now().subtract(const Duration(hours: 2)),
        notes: 'Nasi sisa kemarin',
        recordedBy: 'Admin',
      ),
      Waste(
        id: '2',
        productId: '2',
        productName: 'Ayam Fillet',
        quantity: 0.5,
        unit: 'kg',
        type: WasteType.expiration,
        estimatedCost: 40000,
        recordedAt: DateTime.now().subtract(const Duration(hours: 5)),
        notes: 'Sudah melewati tanggal kadaluarsa',
        recordedBy: 'Admin',
      ),
      Waste(
        id: '3',
        productId: '3',
        productName: 'Sayuran Mix',
        quantity: 1,
        unit: 'kg',
        type: WasteType.damage,
        estimatedCost: 15000,
        recordedAt: DateTime.now().subtract(const Duration(days: 1)),
        notes: 'Rusak saat pengiriman',
        recordedBy: 'Admin',
      ),
    ];
  }

  List<Waste> get todayWaste {
    final today = DateTime.now();
    return wasteRecords.where((waste) {
      return waste.recordedAt.year == today.year &&
          waste.recordedAt.month == today.month &&
          waste.recordedAt.day == today.day;
    }).toList();
  }

  double get todayTotalCost {
    return todayWaste.fold(0.0, (sum, waste) => sum + waste.estimatedCost);
  }

  double get weeklyTotalCost {
    final weekAgo = DateTime.now().subtract(const Duration(days: 7));
    return wasteRecords
        .where((waste) => waste.recordedAt.isAfter(weekAgo))
        .fold(0.0, (sum, waste) => sum + waste.estimatedCost);
  }

  Map<WasteType, double> get wasteByType {
    final result = <WasteType, double>{};
    for (var waste in wasteRecords) {
      result[waste.type] = (result[waste.type] ?? 0) + waste.estimatedCost;
    }
    return result;
  }

  void addWasteRecord(Waste waste) {
    wasteRecords.insert(0, waste);
    HapticFeedback.mediumImpact();
    Get.back();
    Get.snackbar(
      'Berhasil!',
      'Waste record berhasil ditambahkan',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void deleteWasteRecord(Waste waste) {
    wasteRecords.removeWhere((w) => w.id == waste.id);
    HapticFeedback.heavyImpact();
    Get.snackbar(
      'Berhasil!',
      'Waste record berhasil dihapus',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
