import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/employees/controllers/employee.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:intl/intl.dart';

class EmployeeListScreen extends GetView<EmployeeController> {
  const EmployeeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildRoleFilter(),
          Expanded(child: Obx(() => _buildEmployeeList())),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to employee form
        },
        backgroundColor: POSColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Tambah Karyawan',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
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
            child: const Icon(Icons.people, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Employee Management',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Obx(
                  () => Text(
                    '${controller.activeEmployees.length} karyawan aktif',
                    style: const TextStyle(
                      fontSize: 14,
                      color: POSColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoleFilter() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Obx(
        () => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildFilterChip('Semua', null),
              const SizedBox(width: 8),
              ...EmployeeRole.values.map(
                (role) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _buildFilterChip(role.displayName, role),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, EmployeeRole? role) {
    final isSelected = controller.selectedRole.value == role;
    return PressableScale(
      onTap: () => controller.filterByRole(role),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? POSColors.primary : POSColors.background,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? POSColors.primary : POSColors.textSubtle,
            width: 2,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : POSColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildEmployeeList() {
    final employees = controller.filteredEmployees;

    if (employees.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people_outline, size: 80, color: POSColors.textSubtle),
            const SizedBox(height: 16),
            const Text(
              'Belum ada karyawan',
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
      padding: const EdgeInsets.all(24),
      itemCount: employees.length,
      itemBuilder: (context, index) {
        final employee = employees[index];
        return _buildEmployeeCard(employee);
      },
    );
  }

  Widget _buildEmployeeCard(Employee employee) {
    final dateFormatter = DateFormat('dd MMM yyyy');
    final salaryFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: PressableScale(
        onTap: () => controller.selectEmployee(employee),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: POSColors.softShadow,
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: _getRoleColor(
                  employee.role,
                ).withValues(alpha: 0.2),
                child: Text(
                  employee.name[0].toUpperCase(),
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: _getRoleColor(employee.role),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      employee.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: POSColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getRoleColor(
                              employee.role,
                            ).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            employee.role.displayName,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: _getRoleColor(employee.role),
                            ),
                          ),
                        ),
                        if (employee.branchName != null) ...[
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.store,
                            size: 14,
                            color: POSColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            employee.branchName!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: POSColors.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.phone,
                          size: 14,
                          color: POSColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          employee.phone,
                          style: const TextStyle(
                            fontSize: 12,
                            color: POSColors.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Icon(
                          Icons.calendar_today,
                          size: 14,
                          color: POSColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Bergabung: ${dateFormatter.format(employee.joinDate)}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: POSColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    if (employee.salary != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Gaji: ${salaryFormatter.format(employee.salary)}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: POSColors.success,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    onPressed: () {
                      // Edit employee
                    },
                    icon: const Icon(Icons.edit, color: POSColors.primary),
                  ),
                  IconButton(
                    onPressed: () => controller.toggleEmployeeStatus(employee),
                    icon: Icon(
                      employee.isActive ? Icons.toggle_on : Icons.toggle_off,
                      color: employee.isActive
                          ? POSColors.success
                          : POSColors.textSubtle,
                      size: 32,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getRoleColor(EmployeeRole role) {
    switch (role) {
      case EmployeeRole.admin:
        return const Color(0xFFE91E63);
      case EmployeeRole.manager:
        return const Color(0xFF9C27B0);
      case EmployeeRole.cashier:
        return POSColors.primary;
      case EmployeeRole.kitchen:
        return POSColors.warning;
      case EmployeeRole.waiter:
        return POSColors.success;
    }
  }
}
