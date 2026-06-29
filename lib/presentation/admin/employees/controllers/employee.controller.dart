import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class EmployeeController extends GetxController {
  final employees = <Employee>[].obs;
  final selectedEmployee = Rxn<Employee>();
  final selectedRole = Rxn<EmployeeRole>();

  @override
  void onInit() {
    super.onInit();
    _loadEmployees();
  }

  void _loadEmployees() {
    // Mock data - in production, load from Hive
    employees.value = [
      Employee(
        id: 'EMP001',
        name: 'Admin System',
        email: 'admin@dwior.com',
        phone: '081234567890',
        role: EmployeeRole.admin,
        pin: '1234',
        password: 'admin123',
        branchId: '1',
        branchName: 'DWIOR Central',
        salary: 10000000,
        joinDate: DateTime(2024, 1, 1),
      ),
      Employee(
        id: 'EMP002',
        name: 'Budi Santoso',
        email: 'budi@dwior.com',
        phone: '081234567891',
        role: EmployeeRole.manager,
        pin: '2345',
        branchId: '1',
        branchName: 'DWIOR Central',
        salary: 8000000,
        joinDate: DateTime(2024, 1, 15),
      ),
      Employee(
        id: 'EMP003',
        name: 'Siti Rahayu',
        email: 'siti@dwior.com',
        phone: '081234567892',
        role: EmployeeRole.cashier,
        pin: '3456',
        branchId: '1',
        branchName: 'DWIOR Central',
        salary: 5000000,
        joinDate: DateTime(2024, 2, 1),
      ),
      Employee(
        id: 'EMP004',
        name: 'Ahmad Hidayat',
        email: 'ahmad@dwior.com',
        phone: '081234567893',
        role: EmployeeRole.kitchen,
        pin: '4567',
        branchId: '1',
        branchName: 'DWIOR Central',
        salary: 5500000,
        joinDate: DateTime(2024, 2, 15),
      ),
      Employee(
        id: 'EMP005',
        name: 'Dewi Lestari',
        email: 'dewi@dwior.com',
        phone: '081234567894',
        role: EmployeeRole.waiter,
        pin: '5678',
        branchId: '1',
        branchName: 'DWIOR Central',
        salary: 4500000,
        joinDate: DateTime(2024, 3, 1),
      ),
    ];
  }

  List<Employee> get activeEmployees {
    return employees.where((e) => e.isActive).toList();
  }

  List<Employee> get filteredEmployees {
    if (selectedRole.value == null) {
      return activeEmployees;
    }
    return activeEmployees.where((e) => e.role == selectedRole.value).toList();
  }

  Map<EmployeeRole, int> get employeeCountByRole {
    final result = <EmployeeRole, int>{};
    for (var role in EmployeeRole.values) {
      result[role] = activeEmployees.where((e) => e.role == role).length;
    }
    return result;
  }

  void selectEmployee(Employee employee) {
    selectedEmployee.value = employee;
    HapticFeedback.lightImpact();
  }

  void filterByRole(EmployeeRole? role) {
    selectedRole.value = role;
    HapticFeedback.lightImpact();
  }

  void addEmployee(Employee employee) {
    employees.add(employee);
    HapticFeedback.mediumImpact();
    Get.back();
    Get.snackbar(
      'Berhasil!',
      'Karyawan berhasil ditambahkan',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void updateEmployee(Employee employee) {
    final index = employees.indexWhere((e) => e.id == employee.id);
    if (index != -1) {
      employees[index] = employee;
      employees.refresh();
      HapticFeedback.mediumImpact();
      Get.back();
      Get.snackbar(
        'Berhasil!',
        'Karyawan berhasil diupdate',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void toggleEmployeeStatus(Employee employee) {
    final index = employees.indexWhere((e) => e.id == employee.id);
    if (index != -1) {
      employee.isActive = !employee.isActive;
      employees[index] = employee;
      employees.refresh();
      HapticFeedback.mediumImpact();
      Get.snackbar(
        'Berhasil!',
        'Status karyawan berhasil diubah',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void deleteEmployee(Employee employee) {
    employees.removeWhere((e) => e.id == employee.id);
    if (selectedEmployee.value?.id == employee.id) {
      selectedEmployee.value = null;
    }
    HapticFeedback.heavyImpact();
    Get.snackbar(
      'Berhasil!',
      'Karyawan berhasil dihapus',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
