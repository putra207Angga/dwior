import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/reports/payment_reconciliation.screen.dart';
import 'package:dwior/presentation/admin/reports/promo_analytics.screen.dart';

class ReportsController extends GetxController {
  final selectedReport = 0.obs;
}

class ReportsScreen extends GetView<ReportsController> {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
                  gradient: POSColors.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.assessment_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Laporan & Analitik',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width < 900
                            ? 20
                            : 24,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Analisis performa bisnis dan keuangan',
                      style: TextStyle(
                        color: POSColors.textSecondary,
                        fontSize: MediaQuery.of(context).size.width < 900
                            ? 11
                            : 14,
                      ),
                    ),
                  ],
                ),
              ),
              if (MediaQuery.of(context).size.width >= 900) ...[
                const SizedBox(width: 24),
                // Premium Profile Section
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: POSColors.softShadow,
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            "LOKASI AKTIF",
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: POSColors.textSubtle,
                              letterSpacing: 1,
                            ),
                          ),
                          Text(
                            "DWIOR CENTRAL",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                              color: POSColors.primary.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Container(width: 1, height: 32, color: POSColors.border),
                      const SizedBox(width: 16),
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: POSColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: POSColors.primary.withValues(alpha: 0.1),
                          ),
                        ),
                        child: const Icon(
                          Icons.store_rounded,
                          color: POSColors.primary,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 24),

          // Report Type Selector
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: POSColors.softShadow,
            ),
            child: Obx(
              () => Row(
                children: [
                  _buildReportTab(
                    'Rekonsiliasi Pembayaran',
                    Icons.account_balance_wallet,
                    0,
                  ),
                  _buildReportTab('Analitik Promo', Icons.analytics, 1),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Report Content
          Obx(() {
            switch (controller.selectedReport.value) {
              case 0:
                return const PaymentReconciliationScreen();
              case 1:
                return const PromoAnalyticsScreen();
              default:
                return const PaymentReconciliationScreen();
            }
          }),
        ],
      ),
    );
  }

  Widget _buildReportTab(String label, IconData icon, int index) {
    final isSelected = controller.selectedReport.value == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => controller.selectedReport.value = index,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected
                ? POSColors.primary.withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected ? POSColors.primary : POSColors.textSecondary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected
                      ? POSColors.primary
                      : POSColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
