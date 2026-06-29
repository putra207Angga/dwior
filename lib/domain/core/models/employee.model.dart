import 'package:hive/hive.dart';

part 'employee.model.g.dart';

@HiveType(typeId: 27)
enum EmployeeRole {
  @HiveField(0)
  admin,

  @HiveField(1)
  manager,

  @HiveField(2)
  cashier,

  @HiveField(3)
  kitchen,

  @HiveField(4)
  waiter,
}

extension EmployeeRoleExtension on EmployeeRole {
  String get displayName {
    switch (this) {
      case EmployeeRole.admin:
        return 'Admin';
      case EmployeeRole.manager:
        return 'Manager';
      case EmployeeRole.cashier:
        return 'Kasir';
      case EmployeeRole.kitchen:
        return 'Dapur';
      case EmployeeRole.waiter:
        return 'Pelayan';
    }
  }

  List<String> get permissions {
    switch (this) {
      case EmployeeRole.admin:
        return ['*']; // All permissions
      case EmployeeRole.manager:
        return [
          'view_dashboard',
          'view_reports',
          'manage_employees',
          'manage_inventory',
          'manage_tables',
          'manage_reservations',
          'view_kitchen',
        ];
      case EmployeeRole.cashier:
        return [
          'view_cashier',
          'create_order',
          'process_payment',
          'view_customers',
        ];
      case EmployeeRole.kitchen:
        return ['view_kitchen', 'update_order_status'];
      case EmployeeRole.waiter:
        return [
          'view_tables',
          'create_order',
          'update_table_status',
          'view_reservations',
        ];
    }
  }
}

@HiveType(typeId: 28)
class Employee extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String email;

  @HiveField(3)
  String phone;

  @HiveField(4)
  EmployeeRole role;

  @HiveField(5)
  String? branchId;

  @HiveField(6)
  String? branchName;

  @HiveField(7)
  String pin; // 4-6 digit PIN for quick login

  @HiveField(8)
  String? password; // Optional password for admin

  @HiveField(9)
  bool isActive;

  @HiveField(10)
  DateTime joinDate;

  @HiveField(11)
  String? photoUrl;

  @HiveField(12)
  double? salary;

  @HiveField(13)
  String? address;

  Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.branchId,
    this.branchName,
    required this.pin,
    this.password,
    this.isActive = true,
    DateTime? joinDate,
    this.photoUrl,
    this.salary,
    this.address,
  }) : joinDate = joinDate ?? DateTime.now();

  bool hasPermission(String permission) {
    final perms = role.permissions;
    return perms.contains('*') || perms.contains(permission);
  }
}
