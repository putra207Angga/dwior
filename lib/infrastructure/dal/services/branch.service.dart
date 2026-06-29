import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:flutter/foundation.dart';

class BranchService extends GetxService {
  static const String _boxName = 'branches';
  late Box<Branch> _box;

  Future<BranchService> init() async {
    _box = await Hive.openBox<Branch>(_boxName);
    if (_box.isEmpty) {
      await _seedInitialData();
    }
    return this;
  }

  Future<void> _seedInitialData() async {
    final initialBranches = [
      Branch(
        id: '1',
        name: 'Cabang Pusat - Jakarta',
        address: 'Jl. Sudirman No. 123, Jakarta',
        phone: '021-12345678',
        email: 'jakarta@dwior.com',
        managerName: 'Budi Santoso',
        isActive: true,
      ),
      Branch(
        id: '2',
        name: 'Cabang Bandung',
        address: 'Jl. Braga No. 45, Bandung',
        phone: '022-87654321',
        email: 'bandung@dwior.com',
        managerName: 'Siti Nurhaliza',
        isActive: true,
      ),
    ];

    for (var branch in initialBranches) {
      await saveBranch(branch);
    }
    debugPrint('BranchService: Seeded initial data');
  }

  List<Branch> getAllBranches() {
    return _box.values.toList();
  }

  Future<void> saveBranch(Branch branch) async {
    await _box.put(branch.id, branch);
  }

  Future<void> deleteBranch(String id) async {
    await _box.delete(id);
  }

  Future<void> toggleBranchStatus(String id) async {
    final branch = _box.get(id);
    if (branch != null) {
      branch.isActive = !branch.isActive;
      await saveBranch(branch);
    }
  }

  Stream<BoxEvent> watchBranches() {
    return _box.watch();
  }
}
