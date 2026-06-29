import 'package:hive/hive.dart';

part 'payroll.model.g.dart';

@HiveType(typeId: 30)
class Payroll extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String employeeId;

  @HiveField(2)
  String employeeName;

  @HiveField(3)
  DateTime periodStart;

  @HiveField(4)
  DateTime periodEnd;

  @HiveField(5)
  double baseSalary;

  @HiveField(6)
  double commission;

  @HiveField(7)
  double overtime;

  @HiveField(8)
  double bonus;

  @HiveField(9)
  double deductions;

  @HiveField(10)
  double netPay;

  @HiveField(11)
  int workDays;

  @HiveField(12)
  double totalSales;

  @HiveField(13)
  PayrollStatus status;

  @HiveField(14)
  DateTime? paidDate;

  @HiveField(15)
  String? notes;

  Payroll({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.periodStart,
    required this.periodEnd,
    required this.baseSalary,
    this.commission = 0,
    this.overtime = 0,
    this.bonus = 0,
    this.deductions = 0,
    required this.netPay,
    this.workDays = 0,
    this.totalSales = 0,
    this.status = PayrollStatus.draft,
    this.paidDate,
    this.notes,
  });

  double get grossPay {
    return baseSalary + commission + overtime + bonus;
  }

  double calculateNetPay() {
    return grossPay - deductions;
  }

  static Payroll calculate({
    required String employeeId,
    required String employeeName,
    required DateTime periodStart,
    required DateTime periodEnd,
    required double baseSalary,
    required double totalSales,
    required int workDays,
    required double overtimeHours,
    double commissionRate = 0.05,
    double hourlyRate = 50000,
  }) {
    final commission = totalSales * commissionRate;
    final overtime = overtimeHours * hourlyRate * 1.5;
    final grossPay = baseSalary + commission + overtime;

    // Simple deductions (could be more complex)
    final deductions = grossPay * 0.05; // 5% tax
    final netPay = grossPay - deductions;

    return Payroll(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      employeeId: employeeId,
      employeeName: employeeName,
      periodStart: periodStart,
      periodEnd: periodEnd,
      baseSalary: baseSalary,
      commission: commission,
      overtime: overtime,
      deductions: deductions,
      netPay: netPay,
      workDays: workDays,
      totalSales: totalSales,
    );
  }
}

@HiveType(typeId: 31)
enum PayrollStatus {
  @HiveField(0)
  draft,

  @HiveField(1)
  approved,

  @HiveField(2)
  paid,

  @HiveField(3)
  cancelled,
}

extension PayrollStatusExtension on PayrollStatus {
  String get displayName {
    switch (this) {
      case PayrollStatus.draft:
        return 'Draft';
      case PayrollStatus.approved:
        return 'Disetujui';
      case PayrollStatus.paid:
        return 'Dibayar';
      case PayrollStatus.cancelled:
        return 'Dibatalkan';
    }
  }
}
