import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class BranchController extends GetxController {
  final branches = <Branch>[].obs;
  final selectedBranch = Rxn<Branch>();

  @override
  void onInit() {
    super.onInit();
    _loadBranches();
  }

  void _loadBranches() {
    // Mock data - in production, load from Hive
    branches.value = [
      Branch(
        id: '1',
        name: 'DWIOR Central',
        address: 'Jl. Sudirman No. 123, Jakarta Pusat',
        phone: '021-1234567',
        email: 'central@dwior.com',
        isActive: true,
        managerId: 'MGR001',
        managerName: 'Budi Santoso',
        openingDate: DateTime(2024, 1, 15),
        settings: {
          'taxRate': 10.0,
          'serviceCharge': 5.0,
          'openingHour': '08:00',
          'closingHour': '22:00',
        },
      ),
      Branch(
        id: '2',
        name: 'DWIOR Selatan',
        address: 'Jl. TB Simatupang No. 45, Jakarta Selatan',
        phone: '021-7654321',
        email: 'selatan@dwior.com',
        isActive: true,
        managerId: 'MGR002',
        managerName: 'Siti Rahayu',
        openingDate: DateTime(2024, 3, 20),
        settings: {
          'taxRate': 10.0,
          'serviceCharge': 5.0,
          'openingHour': '09:00',
          'closingHour': '21:00',
        },
      ),
      Branch(
        id: '3',
        name: 'DWIOR Barat',
        address: 'Jl. Panjang No. 88, Jakarta Barat',
        phone: '021-9876543',
        email: 'barat@dwior.com',
        isActive: false,
        managerId: 'MGR003',
        managerName: 'Ahmad Hidayat',
        openingDate: DateTime(2024, 6, 10),
        settings: {
          'taxRate': 10.0,
          'serviceCharge': 5.0,
          'openingHour': '10:00',
          'closingHour': '20:00',
        },
      ),
    ];
  }

  List<Branch> get activeBranches {
    return branches.where((b) => b.isActive).toList();
  }

  List<Branch> get inactiveBranches {
    return branches.where((b) => !b.isActive).toList();
  }

  void selectBranch(Branch branch) {
    selectedBranch.value = branch;
    HapticFeedback.lightImpact();
  }

  void addBranch(Branch branch) {
    branches.add(branch);
    HapticFeedback.mediumImpact();
    Get.back();
    Get.snackbar(
      'Berhasil!',
      'Cabang berhasil ditambahkan',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void updateBranch(Branch branch) {
    final index = branches.indexWhere((b) => b.id == branch.id);
    if (index != -1) {
      branches[index] = branch;
      branches.refresh();
      HapticFeedback.mediumImpact();
      Get.back();
      Get.snackbar(
        'Berhasil!',
        'Cabang berhasil diupdate',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void toggleBranchStatus(Branch branch) {
    final index = branches.indexWhere((b) => b.id == branch.id);
    if (index != -1) {
      branch.isActive = !branch.isActive;
      branches[index] = branch;
      branches.refresh();
      HapticFeedback.mediumImpact();
      Get.snackbar(
        'Berhasil!',
        'Status cabang berhasil diubah',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void deleteBranch(Branch branch) {
    // In production, check for active orders first
    branches.removeWhere((b) => b.id == branch.id);
    if (selectedBranch.value?.id == branch.id) {
      selectedBranch.value = null;
    }
    HapticFeedback.heavyImpact();
    Get.snackbar(
      'Berhasil!',
      'Cabang berhasil dihapus',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
