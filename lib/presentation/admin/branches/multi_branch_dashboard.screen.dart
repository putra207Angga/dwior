import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/dal/services/branch.service.dart';
import 'package:fl_chart/fl_chart.dart';

class MultiBranchController extends GetxController {
  final BranchService _branchService = Get.find<BranchService>();
  final branches = <Branch>[].obs;
  final selectedBranch = Rx<Branch?>(null);
  final showAllBranches = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadBranches();
    _listenToChanges();
  }

  void _loadBranches() {
    branches.value = _branchService.getAllBranches();
  }

  void _listenToChanges() {
    _branchService.watchBranches().listen((event) {
      _loadBranches();
    });
  }

  Future<void> addBranch(Branch branch) async {
    await _branchService.saveBranch(branch);
  }

  Future<void> toggleBranch(String id) async {
    await _branchService.toggleBranchStatus(id);
  }

  Future<void> deleteBranch(String id) async {
    await _branchService.deleteBranch(id);
  }

  // Mock sales data per branch
  Map<String, double> get branchSales => {
    'Jakarta': 125000000,
    'Bandung': 87500000,
    'Surabaya': 95000000,
  };

  double get totalSales => branchSales.values.fold(0, (a, b) => a + b);
}

class MultiBranchDashboard extends GetView<MultiBranchController> {
  const MultiBranchDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: POSColors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: POSColors.accentGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.store_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dashboard Multi-Cabang',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Pantau performa semua cabang dalam satu tampilan',
                        style: TextStyle(color: POSColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    final newBranch = Branch(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: 'Cabang Baru',
                      address: 'Alamat Cabang',
                      phone: '-',
                    );
                    controller.addBranch(newBranch);
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Cabang'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: POSColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Total Sales Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: POSColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
                boxShadow: POSColors.softShadow,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Penjualan Semua Cabang',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Rp ${controller.totalSales.toStringAsFixed(0)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Bulan ini',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.trending_up_rounded,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Branch Performance Chart
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: POSColors.softShadow,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Perbandingan Penjualan per Cabang',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: POSColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 300,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 150000000,
                        barTouchData: BarTouchData(enabled: true),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                final branches = controller.branchSales.keys
                                    .toList();
                                if (value.toInt() >= 0 &&
                                    value.toInt() < branches.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text(
                                      branches[value.toInt()],
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 60,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  '${(value / 1000000).toInt()}M',
                                  style: const TextStyle(fontSize: 10),
                                );
                              },
                            ),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barGroups: controller.branchSales.entries
                            .toList()
                            .asMap()
                            .entries
                            .map((entry) {
                              return BarChartGroupData(
                                x: entry.key,
                                barRods: [
                                  BarChartRodData(
                                    toY: entry.value.value,
                                    color: POSColors.primary,
                                    width: 40,
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(8),
                                    ),
                                  ),
                                ],
                              );
                            })
                            .toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Branch List
            const Text(
              'Daftar Cabang',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: POSColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Obx(
              () => ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.branches.length,
                itemBuilder: (context, index) {
                  final branch = controller.branches[index];
                  return _buildBranchCard(branch);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBranchCard(Branch branch) {
    return InkWell(
      onTap: () => controller.toggleBranch(branch.id),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: POSColors.softShadow,
          border: Border.all(
            color: branch.isActive
                ? Colors.transparent
                : Colors.grey.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: POSColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.store,
                color: POSColors.primary,
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    branch.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: POSColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    branch.address,
                    style: const TextStyle(
                      fontSize: 13,
                      color: POSColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.person,
                        size: 14,
                        color: POSColors.textSubtle,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        branch.managerName ?? 'Belum ada manager',
                        style: const TextStyle(
                          fontSize: 12,
                          color: POSColors.textSubtle,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: branch.isActive
                    ? POSColors.success.withValues(alpha: 0.1)
                    : POSColors.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                branch.isActive ? 'Aktif' : 'Nonaktif',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: branch.isActive ? POSColors.success : POSColors.error,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
