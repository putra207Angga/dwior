import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/branches/controllers/branch.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:intl/intl.dart';

class BranchListScreen extends GetView<BranchController> {
  const BranchListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(child: Obx(() => _buildBranchList())),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigate to branch form
        },
        backgroundColor: POSColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Tambah Cabang',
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
            child: const Icon(Icons.store, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Branch Management',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Obx(
                  () => Text(
                    '${controller.activeBranches.length} aktif • ${controller.inactiveBranches.length} non-aktif',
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

  Widget _buildBranchList() {
    if (controller.branches.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.store_outlined, size: 80, color: POSColors.textSubtle),
            const SizedBox(height: 16),
            const Text(
              'Belum ada cabang',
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

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        if (controller.activeBranches.isNotEmpty) ...[
          const Text(
            'Cabang Aktif',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          ...controller.activeBranches.map(
            (branch) => _buildBranchCard(branch),
          ),
        ],
        if (controller.inactiveBranches.isNotEmpty) ...[
          const SizedBox(height: 24),
          const Text(
            'Cabang Non-Aktif',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: POSColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          ...controller.inactiveBranches.map(
            (branch) => _buildBranchCard(branch),
          ),
        ],
      ],
    );
  }

  Widget _buildBranchCard(Branch branch) {
    final dateFormatter = DateFormat('dd MMM yyyy');

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: PressableScale(
        onTap: () => controller.selectBranch(branch),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: branch.isActive
                  ? POSColors.success.withValues(alpha: 0.3)
                  : POSColors.textSubtle.withValues(alpha: 0.3),
              width: 2,
            ),
            boxShadow: POSColors.softShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: branch.isActive
                          ? POSColors.success.withValues(alpha: 0.1)
                          : POSColors.textSubtle.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.store,
                      color: branch.isActive
                          ? POSColors.success
                          : POSColors.textSubtle,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          branch.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: POSColors.textPrimary,
                          ),
                        ),
                        if (branch.managerName != null)
                          Text(
                            'Manager: ${branch.managerName}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: POSColors.textSecondary,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: branch.isActive
                          ? POSColors.success.withValues(alpha: 0.1)
                          : POSColors.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      branch.isActive ? 'AKTIF' : 'NON-AKTIF',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: branch.isActive
                            ? POSColors.success
                            : POSColors.error,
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
                  const Icon(
                    Icons.location_on,
                    size: 16,
                    color: POSColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      branch.address,
                      style: const TextStyle(
                        fontSize: 14,
                        color: POSColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.phone,
                    size: 16,
                    color: POSColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    branch.phone,
                    style: const TextStyle(
                      fontSize: 14,
                      color: POSColors.textPrimary,
                    ),
                  ),
                  if (branch.email != null) ...[
                    const SizedBox(width: 24),
                    const Icon(
                      Icons.email,
                      size: 16,
                      color: POSColors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      branch.email!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: POSColors.textPrimary,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 16,
                    color: POSColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Dibuka: ${dateFormatter.format(branch.openingDate)}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: POSColors.textSecondary,
                    ),
                  ),
                ],
              ),
              if (branch.settings != null) ...[
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildSettingItem(
                        'Pajak',
                        '${branch.settings!['taxRate']}%',
                        Icons.receipt,
                      ),
                    ),
                    Expanded(
                      child: _buildSettingItem(
                        'Service',
                        '${branch.settings!['serviceCharge']}%',
                        Icons.room_service,
                      ),
                    ),
                    Expanded(
                      child: _buildSettingItem(
                        'Jam Buka',
                        '${branch.settings!['openingHour']} - ${branch.settings!['closingHour']}',
                        Icons.access_time,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: PressableScale(
                      onTap: () => controller.toggleBranchStatus(branch),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: branch.isActive
                              ? POSColors.error.withValues(alpha: 0.1)
                              : POSColors.success.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          branch.isActive ? 'Nonaktifkan' : 'Aktifkan',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: branch.isActive
                                ? POSColors.error
                                : POSColors.success,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: PressableScale(
                      onTap: () {
                        // Navigate to edit form
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          gradient: POSColors.primaryGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          'Edit',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  PressableScale(
                    onTap: () => _showDeleteConfirmation(branch),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: POSColors.error.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.delete,
                        color: POSColors.error,
                        size: 20,
                      ),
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

  Widget _buildSettingItem(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: POSColors.textSecondary),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: POSColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: POSColors.textPrimary,
          ),
        ),
      ],
    );
  }

  void _showDeleteConfirmation(Branch branch) {
    Get.dialog(
      AlertDialog(
        title: const Text('Hapus Cabang?'),
        content: Text(
          'Apakah Anda yakin ingin menghapus cabang "${branch.name}"?',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          TextButton(
            onPressed: () {
              Get.back();
              controller.deleteBranch(branch);
            },
            child: const Text(
              'Hapus',
              style: TextStyle(color: POSColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
