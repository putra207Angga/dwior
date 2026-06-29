import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/waste/controllers/waste.controller.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

class WasteReportScreen extends GetView<WasteController> {
  const WasteReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  _buildSummaryCards(),
                  const SizedBox(height: 24),
                  _buildWasteByTypeChart(),
                  const SizedBox(height: 24),
                  _buildRecentWasteList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: POSColors.primaryGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.delete_outline,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Waste Tracking',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Text(
                  'Monitor dan analisis waste',
                  style: TextStyle(
                    fontSize: 14,
                    color: POSColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    return Obx(
      () => Row(
        children: [
          Expanded(
            child: _buildStatCard(
              'Hari Ini',
              formatter.format(controller.todayTotalCost),
              '${controller.todayWaste.length} item',
              POSColors.error,
              Icons.today,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildStatCard(
              '7 Hari Terakhir',
              formatter.format(controller.weeklyTotalCost),
              '${controller.wasteRecords.length} item',
              POSColors.warning,
              Icons.date_range,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildStatCard(
              'Rata-rata Harian',
              formatter.format(controller.weeklyTotalCost / 7),
              'per hari',
              POSColors.primary,
              Icons.trending_down,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    String subtitle,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: POSColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: POSColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWasteByTypeChart() {
    return Container(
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
            'Waste by Type',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
            ),
          ),
          const SizedBox(height: 24),
          Obx(() {
            final wasteByType = controller.wasteByType;
            if (wasteByType.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: Text(
                    'Belum ada data waste',
                    style: TextStyle(color: POSColors.textSecondary),
                  ),
                ),
              );
            }

            return SizedBox(
              height: 200,
              child: Row(
                children: [
                  Expanded(
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 40,
                        sections: wasteByType.entries.map((entry) {
                          final color = _getWasteTypeColor(entry.key);
                          final percentage =
                              (entry.value / controller.weeklyTotalCost * 100);
                          return PieChartSectionData(
                            value: entry.value,
                            title: '${percentage.toStringAsFixed(0)}%',
                            color: color,
                            radius: 50,
                            titleStyle: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: wasteByType.entries.map((entry) {
                      final formatter = NumberFormat.currency(
                        locale: 'id_ID',
                        symbol: 'Rp',
                        decimalDigits: 0,
                      );
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: _getWasteTypeColor(entry.key),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  entry.key.displayName,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: POSColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  formatter.format(entry.value),
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: POSColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRecentWasteList() {
    return Container(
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
            'Recent Waste Records',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Obx(() {
            if (controller.wasteRecords.isEmpty) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: Text(
                    'Belum ada waste record',
                    style: TextStyle(color: POSColors.textSecondary),
                  ),
                ),
              );
            }

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.wasteRecords.take(10).length,
              separatorBuilder: (context, index) => const Divider(height: 24),
              itemBuilder: (context, index) {
                final waste = controller.wasteRecords[index];
                return _buildWasteItem(waste);
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildWasteItem(Waste waste) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );
    final dateFormatter = DateFormat('dd MMM yyyy, HH:mm');

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _getWasteTypeColor(waste.type).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            _getWasteTypeIcon(waste.type),
            color: _getWasteTypeColor(waste.type),
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                waste.productName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: POSColors.textPrimary,
                ),
              ),
              Text(
                '${waste.quantity} ${waste.unit} • ${waste.type.displayName}',
                style: const TextStyle(
                  fontSize: 12,
                  color: POSColors.textSecondary,
                ),
              ),
              if (waste.notes != null)
                Text(
                  waste.notes!,
                  style: const TextStyle(
                    fontSize: 11,
                    color: POSColors.textSubtle,
                    fontStyle: FontStyle.italic,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              formatter.format(waste.estimatedCost),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _getWasteTypeColor(waste.type),
              ),
            ),
            Text(
              dateFormatter.format(waste.recordedAt),
              style: const TextStyle(
                fontSize: 11,
                color: POSColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Color _getWasteTypeColor(WasteType type) {
    switch (type) {
      case WasteType.spoilage:
        return const Color(0xFFE91E63);
      case WasteType.damage:
        return const Color(0xFFFF5722);
      case WasteType.expiration:
        return const Color(0xFFFF9800);
      case WasteType.overproduction:
        return const Color(0xFF9C27B0);
      case WasteType.other:
        return const Color(0xFF607D8B);
    }
  }

  IconData _getWasteTypeIcon(WasteType type) {
    switch (type) {
      case WasteType.spoilage:
        return Icons.coronavirus;
      case WasteType.damage:
        return Icons.broken_image;
      case WasteType.expiration:
        return Icons.event_busy;
      case WasteType.overproduction:
        return Icons.production_quantity_limits;
      case WasteType.other:
        return Icons.help_outline;
    }
  }
}
