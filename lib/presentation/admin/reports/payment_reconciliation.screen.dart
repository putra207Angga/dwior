import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/infrastructure/dal/services/report_export.service.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/utils/responsive_helper.dart';
import 'package:dwior/infrastructure/theme/utils/formatter.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

class PaymentReconciliationController extends GetxController {
  final selectedDate = DateTime.now().obs;
  final payments = <Payment>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadPayments();
  }

  void _loadPayments() {
    // Mock data - in production, load from Hive filtered by date
    final today = DateTime.now();
    payments.value = [
      Payment(
        id: '1',
        method: PaymentMethod.cash,
        amount: 2500000,
        status: PaymentStatus.success,
        timestamp: today,
        orderId: 'ORD001',
      ),
      Payment(
        id: '2',
        method: PaymentMethod.qris,
        amount: 1500000,
        status: PaymentStatus.success,
        timestamp: today,
        orderId: 'ORD002',
      ),
      Payment(
        id: '3',
        method: PaymentMethod.gopay,
        amount: 750000,
        status: PaymentStatus.success,
        timestamp: today,
        orderId: 'ORD003',
      ),
      Payment(
        id: '4',
        method: PaymentMethod.ovo,
        amount: 500000,
        status: PaymentStatus.success,
        timestamp: today,
        orderId: 'ORD004',
      ),
      Payment(
        id: '5',
        method: PaymentMethod.dana,
        amount: 350000,
        status: PaymentStatus.success,
        timestamp: today,
        orderId: 'ORD005',
      ),
      Payment(
        id: '6',
        method: PaymentMethod.debitCard,
        amount: 1200000,
        status: PaymentStatus.success,
        timestamp: today,
        orderId: 'ORD006',
      ),
    ];
  }

  Map<PaymentMethod, double> get paymentSummary {
    final summary = <PaymentMethod, double>{};
    for (var payment in payments) {
      summary[payment.method] = (summary[payment.method] ?? 0) + payment.amount;
    }
    return summary;
  }

  double get totalExpected => payments.fold(0, (sum, p) => sum + p.amount);

  // Simulate actual cash counted (could be different)
  double get totalActual =>
      totalExpected; // In real app, this would be manual input

  double get discrepancy => totalActual - totalExpected;

  void exportToExcel() async {
    final exportService = Get.find<ReportExportService>();
    final summary = paymentSummary;
    final headers = ['Metode Pembayaran', 'Jumlah', 'Persentase'];
    final data = summary.entries.map((entry) {
      final percentage = (entry.value / totalExpected * 100);
      return [
        entry.key.displayName,
        'Rp${entry.value.toStringAsFixed(0)}',
        '${percentage.toStringAsFixed(1)}%',
      ];
    }).toList();

    final filePath = await exportService.exportToExcel(
      reportName:
          'Rekonsiliasi_Pembayaran_${DateFormat('yyyyMMdd').format(selectedDate.value)}',
      headers: headers,
      data: data,
    );

    if (filePath != null) {
      Get.snackbar(
        'Export Berhasil',
        'Laporan telah disimpan di: $filePath',
        backgroundColor: POSColors.success,
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        'Export Gagal',
        'Terjadi kesalahan saat mengekspor laporan',
        backgroundColor: POSColors.error,
        colorText: Colors.white,
      );
    }
  }
}

class PaymentReconciliationScreen
    extends GetView<PaymentReconciliationController> {
  const PaymentReconciliationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    return Container(
      color: POSColors.background,
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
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
                    Icons.account_balance_wallet_rounded,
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
                        'Rekonsiliasi Pembayaran',
                        style: TextStyle(
                          fontSize: isMobile ? 18 : 24,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Ringkasan pembayaran harian per metode',
                        style: TextStyle(
                          color: POSColors.textSecondary,
                          fontSize: isMobile ? 11 : 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () => controller.exportToExcel(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: POSColors.success,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12 : 24,
                      vertical: isMobile ? 12 : 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: isMobile
                      ? const Icon(Icons.file_download)
                      : const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.file_download),
                            SizedBox(width: 8),
                            Text('Export Excel'),
                          ],
                        ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Date Selector
            Obx(
              () => Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: POSColors.softShadow,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, color: POSColors.primary),
                    const SizedBox(width: 12),
                    Text(
                      DateFormat(
                        'EEEE, dd MMMM yyyy',
                        'id_ID',
                      ).format(controller.selectedDate.value),
                      style: TextStyle(
                        fontSize: isMobile ? 14 : 16,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Summary Cards
            Obx(
              () => Column(
                children: [
                  Row(
                    children: [
                      _buildSummaryCard(
                        'Total Diharapkan',
                        POSFormatter.formatCurrency(controller.totalExpected),
                        Icons.trending_up,
                        POSColors.primary,
                        isMobile: isMobile,
                      ),
                      const SizedBox(width: 16),
                      _buildSummaryCard(
                        'Total Aktual',
                        POSFormatter.formatCurrency(controller.totalActual),
                        Icons.account_balance,
                        POSColors.success,
                        isMobile: isMobile,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildSummaryCard(
                        'Selisih',
                        POSFormatter.formatCurrency(controller.discrepancy),
                        controller.discrepancy >= 0
                            ? Icons.check_circle
                            : Icons.warning,
                        controller.discrepancy >= 0
                            ? POSColors.success
                            : POSColors.error,
                        isMobile: isMobile,
                      ),
                      const Expanded(child: SizedBox()), // Spacer
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Payment Method Breakdown
            // Payment Method Breakdown
            Column(
              children: [
                // Chart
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
                        'Distribusi Metode Pembayaran',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: Obx(
                          () => PieChart(
                            PieChartData(
                              sectionsSpace: 2,
                              centerSpaceRadius: 60,
                              sections: _buildPieChartSections(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Details List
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
                        'Rincian per Metode',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Obx(() {
                        final summary = controller.paymentSummary;
                        return Column(
                          children: PaymentMethod.values.map((method) {
                            final amount = summary[method] ?? 0;
                            final percentage = controller.totalExpected > 0
                                ? (amount / controller.totalExpected * 100)
                                      .toDouble()
                                : 0.0;

                            return _buildPaymentMethodRow(
                              method,
                              amount,
                              percentage,
                            );
                          }).toList(),
                        );
                      }),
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
    Color color, {
    bool isMobile = false,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(isMobile ? 12 : 20),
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
                  padding: EdgeInsets.all(isMobile ? 8 : 12),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: isMobile ? 18 : 24),
                ),
                const Spacer(),
              ],
            ),
            SizedBox(height: isMobile ? 12 : 16),
            Text(
              value,
              style: TextStyle(
                fontSize: isMobile ? 16 : 22,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: isMobile ? 10 : 12,
                color: POSColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> _buildPieChartSections() {
    final summary = controller.paymentSummary;
    final total = controller.totalExpected;

    final colors = {
      PaymentMethod.cash: const Color(0xFF4CAF50),
      PaymentMethod.qris: const Color(0xFF2196F3),
      PaymentMethod.gopay: const Color(0xFF00AA13),
      PaymentMethod.ovo: const Color(0xFF4C3494),
      PaymentMethod.dana: const Color(0xFF118EEA),
      PaymentMethod.debitCard: const Color(0xFFFF9800),
    };

    return summary.entries.where((e) => e.value > 0).map((entry) {
      final percentage = (entry.value / total * 100);
      return PieChartSectionData(
        value: entry.value,
        title: '${percentage.toStringAsFixed(1)}%',
        color: colors[entry.key] ?? POSColors.primary,
        radius: 80,
        titleStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  Widget _buildPaymentMethodRow(
    PaymentMethod method,
    double amount,
    double percentage,
  ) {
    final colors = {
      PaymentMethod.cash: const Color(0xFF4CAF50),
      PaymentMethod.qris: const Color(0xFF2196F3),
      PaymentMethod.gopay: const Color(0xFF00AA13),
      PaymentMethod.ovo: const Color(0xFF4C3494),
      PaymentMethod.dana: const Color(0xFF118EEA),
      PaymentMethod.debitCard: const Color(0xFFFF9800),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: POSColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 40,
            decoration: BoxDecoration(
              color: colors[method],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  method.displayName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: POSColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Rp${amount.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: POSColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${percentage.toStringAsFixed(1)}%',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: colors[method],
            ),
          ),
        ],
      ),
    );
  }
}
