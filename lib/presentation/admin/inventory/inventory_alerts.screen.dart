import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/inventory/controllers/inventory_alert.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:intl/intl.dart';

class InventoryAlertsScreen extends GetView<InventoryAlertController> {
  const InventoryAlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildSummaryCards(),
          Expanded(child: Obx(() => _buildAlertList())),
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
              Icons.warning_amber_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Inventory Alerts',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Obx(
                  () => Text(
                    '${controller.activeAlerts.length} alert aktif',
                    style: const TextStyle(
                      fontSize: 14,
                      color: POSColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => PressableScale(
              onTap: controller.toggleShowResolved,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: controller.showResolvedAlerts.value
                      ? POSColors.primary
                      : POSColors.background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: POSColors.primary, width: 2),
                ),
                child: Row(
                  children: [
                    Icon(
                      controller.showResolvedAlerts.value
                          ? Icons.check_circle
                          : Icons.warning_amber_rounded,
                      color: controller.showResolvedAlerts.value
                          ? Colors.white
                          : POSColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      controller.showResolvedAlerts.value
                          ? 'Resolved'
                          : 'Active',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: controller.showResolvedAlerts.value
                            ? Colors.white
                            : POSColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Obx(
        () => Row(
          children: [
            Expanded(
              child: _buildSeverityCard(
                'Critical',
                controller.criticalCount.toString(),
                POSColors.error,
                Icons.error,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildSeverityCard(
                'High',
                controller.highCount.toString(),
                POSColors.warning,
                Icons.warning,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildSeverityCard(
                'Medium',
                controller.mediumCount.toString(),
                POSColors.primary,
                Icons.info,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeverityCard(
    String title,
    String count,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  color.withValues(alpha: 0.2),
                  color.withValues(alpha: 0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                count,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: color,
                  letterSpacing: -1,
                ),
              ),
              Text(
                title.toUpperCase(),
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: POSColors.textSubtle,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAlertList() {
    final alerts = controller.displayedAlerts;

    if (alerts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: POSColors.primary.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(
                controller.showResolvedAlerts.value
                    ? Icons.verified_rounded
                    : Icons.inventory_2_rounded,
                size: 80,
                color: POSColors.primary.withValues(alpha: 0.2),
              ),
            ),
            const SizedBox(height: 32),
            Text(
              controller.showResolvedAlerts.value
                  ? 'Riwayat Alert Bersih'
                  : 'Stok Terkendali!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: POSColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              controller.showResolvedAlerts.value
                  ? 'Belum ada alert yang diselesaikan sistem.'
                  : 'Semua item inventaris berada di atas batas aman.',
              style: TextStyle(color: POSColors.textSecondary, fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
      itemCount: alerts.length,
      itemBuilder: (context, index) {
        final alert = alerts[index];
        return _buildAlertCard(alert);
      },
    );
  }

  Widget _buildAlertCard(InventoryAlert alert) {
    final dateFormatter = DateFormat('dd MMM, HH:mm');
    final color = _getSeverityColor(alert.severity);

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.08),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color.withValues(alpha: 0.05), Colors.white],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: color.withValues(alpha: 0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          _getSeverityIcon(alert.severity),
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              alert.productName,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: POSColors.textPrimary,
                                letterSpacing: -0.5,
                              ),
                            ),
                            Text(
                              alert.severityText.toUpperCase(),
                              style: TextStyle(
                                fontSize: 11,
                                color: color,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${alert.stockPercentage.toStringAsFixed(0)}%',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: color,
                            ),
                          ),
                          const Text(
                            'SISA STOK',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: POSColors.textSubtle,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Stack(
                    children: [
                      Container(
                        height: 12,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: POSColors.background,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      TweenAnimationBuilder<double>(
                        duration: const Duration(milliseconds: 800),
                        curve: Curves.easeOutCubic,
                        tween: Tween(
                          begin: 0,
                          end: alert.stockPercentage / 100,
                        ),
                        builder: (context, value, child) =>
                            FractionallySizedBox(
                              widthFactor: value.clamp(0.0, 1.0),
                              child: Container(
                                height: 12,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      color,
                                      color.withValues(alpha: 0.7),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                  boxShadow: [
                                    BoxShadow(
                                      color: color.withValues(alpha: 0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 28),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatItem(
                        'STOK SAAT INI',
                        '${alert.currentStock}',
                        alert.unit,
                        color,
                      ),
                      _buildStatItem(
                        'BATAS MINIMUM',
                        '${alert.minimumStock}',
                        alert.unit,
                        POSColors.textPrimary,
                      ),
                      _buildStatItem(
                        'LAPORAN PADA',
                        dateFormatter.format(alert.createdAt),
                        '',
                        POSColors.textSecondary,
                      ),
                    ],
                  ),
                  if (!alert.isResolved) ...[
                    const SizedBox(height: 32),
                    PressableScale(
                      onTap: () => controller.resolveAlert(alert),
                      child: Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: POSColors.primaryGradient,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: POSColors.primary.withValues(alpha: 0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'TANDAI SELESAI',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    String unit,
    Color valueColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w900,
            color: POSColors.textSubtle,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: valueColor,
              ),
            ),
            if (unit.isNotEmpty) ...[
              const SizedBox(width: 4),
              Text(
                unit,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: POSColors.textSubtle,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Color _getSeverityColor(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.critical:
        return POSColors.error;
      case AlertSeverity.high:
        return POSColors.warning;
      case AlertSeverity.medium:
        return POSColors.primary;
      case AlertSeverity.low:
        return POSColors.success;
    }
  }

  IconData _getSeverityIcon(AlertSeverity severity) {
    switch (severity) {
      case AlertSeverity.critical:
        return Icons.gpp_maybe_rounded;
      case AlertSeverity.high:
        return Icons.warning_amber_rounded;
      case AlertSeverity.medium:
        return Icons.info_outline_rounded;
      case AlertSeverity.low:
        return Icons.check_circle_outline_rounded;
    }
  }
}
