import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:fl_chart/fl_chart.dart';

class PromoAnalyticsController extends GetxController {
  final promos = <Promo>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadPromos();
  }

  void _loadPromos() {
    // Mock data with usage statistics
    promos.value = [
      Promo(
        id: '1',
        name: 'Diskon Weekend 20%',
        type: PromoType.percentage,
        value: 20,
        startDate: DateTime.now().subtract(const Duration(days: 30)),
        endDate: DateTime.now().add(const Duration(days: 30)),
        isActive: true,
        currentUsage: 45,
        maxUsage: 100,
      ),
      Promo(
        id: '2',
        name: 'Cashback Rp 50.000',
        type: PromoType.fixedAmount,
        value: 50000,
        startDate: DateTime.now().subtract(const Duration(days: 15)),
        endDate: DateTime.now().add(const Duration(days: 15)),
        isActive: true,
        currentUsage: 28,
        maxUsage: 50,
      ),
      Promo(
        id: '3',
        name: 'Buy 1 Get 1 Kopi',
        type: PromoType.buyOneGetOne,
        value: 0,
        startDate: DateTime.now().subtract(const Duration(days: 7)),
        endDate: DateTime.now().add(const Duration(days: 7)),
        isActive: true,
        currentUsage: 67,
        maxUsage: 100,
      ),
    ];
  }

  // Mock revenue impact data
  double getRevenueImpact(Promo promo) {
    // Simulate revenue generated with this promo
    return promo.currentUsage * 150000.0; // Avg order value
  }

  double getDiscountGiven(Promo promo) {
    // Simulate total discount given
    if (promo.type == PromoType.percentage) {
      return promo.currentUsage * 150000 * (promo.value / 100);
    } else if (promo.type == PromoType.fixedAmount) {
      return promo.currentUsage * promo.value;
    }
    return promo.currentUsage * 25000; // Estimate for BOGO
  }

  double getROI(Promo promo) {
    final revenue = getRevenueImpact(promo);
    final discount = getDiscountGiven(promo);
    if (discount == 0) return 0;
    return ((revenue - discount) / discount) * 100;
  }

  List<Promo> get topPromos {
    final sorted = List<Promo>.from(promos);
    sorted.sort((a, b) => b.currentUsage.compareTo(a.currentUsage));
    return sorted.take(5).toList();
  }

  double get totalDiscountGiven {
    return promos.fold(0, (sum, p) => sum + getDiscountGiven(p));
  }

  double get totalRevenue {
    return promos.fold(0, (sum, p) => sum + getRevenueImpact(p));
  }
}

class PromoAnalyticsScreen extends GetView<PromoAnalyticsController> {
  const PromoAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: POSColors.background,
      child: Padding(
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
                    Icons.analytics_rounded,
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
                        'Analitik Promo',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Performa dan efektivitas program promo',
                        style: TextStyle(color: POSColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Get.snackbar(
                      'Export',
                      'Laporan analitik berhasil diekspor',
                      backgroundColor: POSColors.success,
                      colorText: Colors.white,
                    );
                  },
                  icon: const Icon(Icons.file_download),
                  label: const Text('Export Report'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: POSColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Summary Cards
            Obx(
              () => Column(
                children: [
                  Row(
                    children: [
                      _buildSummaryCard(
                        'Total Diskon Diberikan',
                        'Rp${(controller.totalDiscountGiven / 1000000).toStringAsFixed(1)}M',
                        Icons.discount,
                        POSColors.warning,
                      ),
                      const SizedBox(width: 16),
                      _buildSummaryCard(
                        'Revenue dengan Promo',
                        'Rp${(controller.totalRevenue / 1000000).toStringAsFixed(1)}M',
                        Icons.trending_up,
                        POSColors.success,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildSummaryCard(
                        'Promo Aktif',
                        controller.promos
                            .where((p) => p.isActive)
                            .length
                            .toString(),
                        Icons.local_offer,
                        POSColors.primary,
                      ),
                      const Expanded(
                        child: SizedBox(),
                      ), // Spacer for row alignment
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Charts and Details
            Column(
              children: [
                // Usage Chart
                Container(
                  height: 350, // Fixed height for chart
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: POSColors.softShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Penggunaan Promo',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: Obx(
                          () => BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: 100,
                              barTouchData: BarTouchData(enabled: true),
                              titlesData: FlTitlesData(
                                show: true,
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 32,
                                    getTitlesWidget: (value, meta) {
                                      if (value.toInt() >= 0 &&
                                          value.toInt() <
                                              controller.promos.length) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8,
                                          ),
                                          child: Text(
                                            'P${value.toInt() + 1}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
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
                                    reservedSize: 40,
                                    getTitlesWidget: (value, meta) {
                                      return Text(
                                        value.toInt().toString(),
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
                              barGroups: controller.promos.asMap().entries.map((
                                entry,
                              ) {
                                return BarChartGroupData(
                                  x: entry.key,
                                  barRods: [
                                    BarChartRodData(
                                      toY: entry.value.currentUsage.toDouble(),
                                      color: POSColors.primary,
                                      width: 30,
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(6),
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Top Promos List
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: POSColors.softShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Promo Paling Efektif',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Obx(
                        () => Column(
                          children: controller.topPromos.asMap().entries.map((
                            entry,
                          ) {
                            return _buildPromoCard(entry.value, entry.key + 1);
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: POSColors.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: POSColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoCard(Promo promo, int rank) {
    final revenue = controller.getRevenueImpact(promo);
    final discount = controller.getDiscountGiven(promo);
    final roi = controller.getROI(promo);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: POSColors.background,
        borderRadius: BorderRadius.circular(16),
        border: rank <= 3
            ? Border.all(
                color: rank == 1
                    ? const Color(0xFFFFD700)
                    : rank == 2
                    ? const Color(0xFFC0C0C0)
                    : const Color(0xFFCD7F32),
                width: 2,
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: rank <= 3
                      ? (rank == 1
                            ? const Color(0xFFFFD700)
                            : rank == 2
                            ? const Color(0xFFC0C0C0)
                            : const Color(0xFFCD7F32))
                      : POSColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '#$rank',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      promo.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textPrimary,
                      ),
                    ),
                    Text(
                      promo.type.displayName,
                      style: const TextStyle(
                        fontSize: 11,
                        color: POSColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: POSColors.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${promo.currentUsage}x',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: POSColors.success,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Revenue',
                      style: TextStyle(
                        fontSize: 10,
                        color: POSColors.textSubtle,
                      ),
                    ),
                    Text(
                      'Rp${(revenue / 1000000).toStringAsFixed(1)}M',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: POSColors.success,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Diskon',
                      style: TextStyle(
                        fontSize: 10,
                        color: POSColors.textSubtle,
                      ),
                    ),
                    Text(
                      'Rp${(discount / 1000000).toStringAsFixed(1)}M',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: POSColors.warning,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ROI',
                      style: TextStyle(
                        fontSize: 10,
                        color: POSColors.textSubtle,
                      ),
                    ),
                    Text(
                      '${roi.toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: POSColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
