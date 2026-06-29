import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:intl/intl.dart';

class PayrollController extends GetxController {
  final payrolls = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadPayrolls();
  }

  void _loadPayrolls() {
    payrolls.value = [
      {
        'employeeId': 'EMP001',
        'employeeName': 'Admin System',
        'baseSalary': 10000000,
        'bonus': 500000,
        'deductions': 100000,
        'netSalary': 10400000,
        'month': 'Januari 2026',
        'isPaid': true,
      },
      {
        'employeeId': 'EMP002',
        'employeeName': 'Budi Santoso',
        'baseSalary': 8000000,
        'bonus': 300000,
        'deductions': 80000,
        'netSalary': 8220000,
        'month': 'Januari 2026',
        'isPaid': true,
      },
      {
        'employeeId': 'EMP003',
        'employeeName': 'Siti Rahayu',
        'baseSalary': 5000000,
        'bonus': 200000,
        'deductions': 50000,
        'netSalary': 5150000,
        'month': 'Januari 2026',
        'isPaid': false,
      },
    ];
  }

  double get totalPayroll {
    return payrolls.fold(
      0.0,
      (sum, p) => sum + (p['netSalary'] as num).toDouble(),
    );
  }

  double get paidPayroll {
    return payrolls
        .where((p) => p['isPaid'] == true)
        .fold(0.0, (sum, p) => sum + (p['netSalary'] as num).toDouble());
  }

  double get unpaidPayroll {
    return payrolls
        .where((p) => p['isPaid'] == false)
        .fold(0.0, (sum, p) => sum + (p['netSalary'] as num).toDouble());
  }
}

class PayrollScreen extends GetView<PayrollController> {
  const PayrollScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildSummaryCards(),
          Expanded(child: Obx(() => _buildPayrollList())),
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
            child: const Icon(Icons.payments, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Payroll Management',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Text(
                  'Januari 2026',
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

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Obx(
        () => Row(
          children: [
            Expanded(
              child: _buildStatCard(
                'Total Payroll',
                formatter.format(controller.totalPayroll),
                POSColors.primary,
                Icons.account_balance_wallet,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                'Paid',
                formatter.format(controller.paidPayroll),
                POSColors.success,
                Icons.check_circle,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildStatCard(
                'Unpaid',
                formatter.format(controller.unpaidPayroll),
                POSColors.warning,
                Icons.pending,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
                  fontSize: 12,
                  color: POSColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPayrollList() {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    if (controller.payrolls.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.payments_outlined,
              size: 80,
              color: POSColors.textSubtle,
            ),
            const SizedBox(height: 16),
            const Text(
              'Belum ada payroll',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: POSColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      itemCount: controller.payrolls.length,
      itemBuilder: (context, index) {
        final payroll = controller.payrolls[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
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
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: POSColors.primary.withValues(alpha: 0.2),
                      child: Text(
                        payroll['employeeName'][0],
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: POSColors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            payroll['employeeName'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              color: POSColors.textPrimary,
                            ),
                          ),
                          Text(
                            payroll['employeeId'],
                            style: const TextStyle(
                              fontSize: 12,
                              color: POSColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color:
                            (payroll['isPaid']
                                    ? POSColors.success
                                    : POSColors.warning)
                                .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        payroll['isPaid'] ? 'PAID' : 'UNPAID',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: payroll['isPaid']
                              ? POSColors.success
                              : POSColors.warning,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Base Salary',
                            style: TextStyle(
                              fontSize: 11,
                              color: POSColors.textSecondary,
                            ),
                          ),
                          Text(
                            formatter.format(payroll['baseSalary']),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: POSColors.textPrimary,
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
                            'Bonus',
                            style: TextStyle(
                              fontSize: 11,
                              color: POSColors.textSecondary,
                            ),
                          ),
                          Text(
                            formatter.format(payroll['bonus']),
                            style: const TextStyle(
                              fontSize: 14,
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
                            'Deductions',
                            style: TextStyle(
                              fontSize: 11,
                              color: POSColors.textSecondary,
                            ),
                          ),
                          Text(
                            formatter.format(payroll['deductions']),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: POSColors.error,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Net Salary',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textSecondary,
                      ),
                    ),
                    Text(
                      formatter.format(payroll['netSalary']),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: POSColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
