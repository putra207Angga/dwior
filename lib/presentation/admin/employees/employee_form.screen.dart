import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/controllers/admin.controller.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';

class EmployeeFormScreen extends StatefulWidget {
  final User? employee;
  const EmployeeFormScreen({super.key, this.employee});

  @override
  State<EmployeeFormScreen> createState() => _EmployeeFormScreenState();
}

class _EmployeeFormScreenState extends State<EmployeeFormScreen> {
  final AdminController controller = Get.find<AdminController>();
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late Rx<UserRole> _selectedRole;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.employee?.name ?? "");
    _emailController = TextEditingController(
      text: widget.employee?.email ?? "",
    );
    _selectedRole = (widget.employee?.role ?? UserRole.cashier).obs;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      if (widget.employee == null) {
        controller.addEmployee(
          _nameController.text,
          _emailController.text,
          _selectedRole.value,
        );
      } else {
        final updated = User(
          id: widget.employee!.id,
          name: _nameController.text,
          email: _emailController.text,
          role: _selectedRole.value,
        );
        final index = controller.employees.indexOf(widget.employee!);
        if (index != -1) {
          controller.employees[index] = updated;
        }
      }
      Get.back();
      HapticFeedback.heavyImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      appBar: AppBar(
        title: Text(
          widget.employee == null ? "Tambah Staf Baru" : "Edit Profil Staf",
        ),
        backgroundColor: Colors.white,
        foregroundColor: POSColors.textPrimary,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text(
              "SIMPAN",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle("Informasi Profil"),
              _buildTextField(
                _nameController,
                "Nama Lengkap",
                Icons.person_rounded,
                validator: (v) => v!.isEmpty ? "Nama wajib diisi" : null,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                _emailController,
                "Alamat Email",
                Icons.email_rounded,
                keyboardType: TextInputType.emailAddress,
                validator: (v) =>
                    !v!.contains("@") ? "Email tidak valid" : null,
              ),
              const SizedBox(height: 32),
              _buildSectionTitle("Peran & Akses"),
              Obx(
                () => Column(
                  children: UserRole.values.map((role) {
                    return _buildRoleOption(role);
                  }).toList(),
                ),
              ),
              const SizedBox(height: 48),
              if (widget.employee != null &&
                  widget.employee!.role != UserRole.admin)
                Center(
                  child: TextButton.icon(
                    onPressed: () {
                      controller.removeEmployee(widget.employee!);
                      Get.back();
                    },
                    icon: const Icon(
                      Icons.person_remove_rounded,
                      color: Colors.red,
                    ),
                    label: const Text(
                      "Hapus Akses Staf",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w900,
          color: POSColors.textSubtle,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: POSColors.glassShadow,
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20, color: POSColors.primary),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildRoleOption(UserRole role) {
    String label;
    String desc;
    IconData icon;
    Color color;

    switch (role) {
      case UserRole.admin:
        label = "Admin";
        desc = "Akses penuh ke semua fitur manajemen.";
        icon = Icons.admin_panel_settings_rounded;
        color = POSColors.accentBlue;
        break;
      case UserRole.cashier:
        label = "Kasir";
        desc = "Memproses transaksi dan pesanan.";
        icon = Icons.point_of_sale_rounded;
        color = POSColors.primary;
        break;
      case UserRole.chef:
        label = "Staf Produksi / Dapur";
        desc = "Melihat pesanan aktif dan status produksi.";
        icon = Icons.restaurant_menu_rounded;
        color = POSColors.accentOrange;
        break;
      case UserRole.stockManager:
        label = "Manajer Stok";
        desc = "Kelola inventaris dan pengadaan barang.";
        icon = Icons.inventory_rounded;
        color = Colors.teal;
        break;
      case UserRole.owner:
        label = "Pemilik";
        desc = "Pemantauan performa bisnis tingkat tinggi.";
        icon = Icons.account_balance_rounded;
        color = Colors.purple;
        break;
    }

    bool isSelected = _selectedRole.value == role;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: PressableScale(
        onTap: () {
          _selectedRole.value = role;
          HapticFeedback.selectionClick();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? color.withValues(alpha: 0.1) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? color : Colors.transparent,
              width: 1.5,
            ),
            boxShadow: isSelected ? null : POSColors.softShadow,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected ? color : color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: isSelected ? Colors.white : color,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: isSelected ? color : POSColors.textPrimary,
                      ),
                    ),
                    Text(
                      desc,
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected
                            ? color.withValues(alpha: 0.7)
                            : POSColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                Icon(Icons.check_circle_rounded, color: color, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}
