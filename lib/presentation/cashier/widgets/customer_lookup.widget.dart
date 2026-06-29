import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class CustomerLookupController extends GetxController {
  final searchQuery = ''.obs;
  final selectedCustomer = Rx<Customer?>(null);
  final searchResults = <Customer>[].obs;

  // Mock customer database - in real app, this would come from HiveService
  final customers = <Customer>[
    Customer(
      id: '1',
      name: 'Budi Santoso',
      phone: '08123456789',
      email: 'budi@email.com',
      tier: LoyaltyTier.gold,
      points: 7500,
      joinDate: DateTime(2024, 1, 15),
      totalSpent: 2500000,
    ),
    Customer(
      id: '2',
      name: 'Siti Nurhaliza',
      phone: '08198765432',
      tier: LoyaltyTier.platinum,
      points: 18000,
      joinDate: DateTime(2023, 6, 10),
      totalSpent: 5000000,
    ),
    Customer(
      id: '3',
      name: 'Ahmad Wijaya',
      phone: '08567891234',
      tier: LoyaltyTier.silver,
      points: 2500,
      joinDate: DateTime(2025, 3, 20),
      totalSpent: 750000,
    ),
  ].obs;

  void searchCustomer(String query) {
    searchQuery.value = query;

    if (query.isEmpty) {
      searchResults.clear();
      return;
    }

    searchResults.value = customers.where((customer) {
      return customer.name.toLowerCase().contains(query.toLowerCase()) ||
          (customer.phone?.contains(query) ?? false);
    }).toList();
  }

  void selectCustomer(Customer customer) {
    selectedCustomer.value = customer;
    searchQuery.value = '';
    searchResults.clear();
    HapticFeedback.mediumImpact();
  }

  void clearCustomer() {
    selectedCustomer.value = null;
    HapticFeedback.lightImpact();
  }

  void registerNewCustomer(String name, String phone) {
    final newCustomer = Customer(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      phone: phone,
      joinDate: DateTime.now(),
    );

    customers.add(newCustomer);
    selectedCustomer.value = newCustomer;
    HapticFeedback.mediumImpact();
  }
}

class CustomerLookupWidget extends GetView<CustomerLookupController> {
  const CustomerLookupWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
              const Icon(
                Icons.person_search_rounded,
                color: POSColors.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'Pelanggan',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: POSColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Obx(() {
            if (controller.selectedCustomer.value != null) {
              return _buildCustomerCard(controller.selectedCustomer.value!);
            }
            return _buildSearchField();
          }),

          // Search results
          Obx(() {
            if (controller.searchResults.isEmpty) {
              return const SizedBox.shrink();
            }

            return Container(
              margin: const EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                color: POSColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: controller.searchResults.length,
                itemBuilder: (context, index) {
                  final customer = controller.searchResults[index];
                  return ListTile(
                    onTap: () => controller.selectCustomer(customer),
                    leading: CircleAvatar(
                      backgroundColor: _getTierColor(customer.tier),
                      child: Text(
                        customer.name[0].toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(customer.name),
                    subtitle: Text(
                      '${customer.tier.displayName} • ${customer.points} poin',
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Column(
      children: [
        TextField(
          onChanged: controller.searchCustomer,
          decoration: InputDecoration(
            hintText: 'Cari nama atau nomor HP...',
            prefixIcon: const Icon(Icons.search, size: 20),
            filled: true,
            fillColor: POSColors.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: _showRegisterDialog,
          icon: const Icon(Icons.person_add, size: 18),
          label: const Text('Daftar Pelanggan Baru'),
          style: TextButton.styleFrom(foregroundColor: POSColors.primary),
        ),
      ],
    );
  }

  Widget _buildCustomerCard(Customer customer) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            _getTierColor(customer.tier).withValues(alpha: 0.1),
            _getTierColor(customer.tier).withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getTierColor(customer.tier).withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: _getTierColor(customer.tier),
            radius: 24,
            child: Text(
              customer.name[0].toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  customer.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: _getTierColor(customer.tier),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        customer.tier.displayName.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${customer.points} poin',
                      style: TextStyle(
                        fontSize: 12,
                        color: _getTierColor(customer.tier),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (customer.tier.discountPercentage > 0) ...[
                      const SizedBox(width: 8),
                      Text(
                        '${customer.tier.discountPercentage.toInt()}% diskon',
                        style: const TextStyle(
                          fontSize: 11,
                          color: POSColors.accentOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: controller.clearCustomer,
            icon: const Icon(Icons.close, size: 20),
            color: POSColors.textSecondary,
          ),
        ],
      ),
    );
  }

  Color _getTierColor(LoyaltyTier tier) {
    switch (tier) {
      case LoyaltyTier.bronze:
        return const Color(0xFFCD7F32);
      case LoyaltyTier.silver:
        return const Color(0xFFC0C0C0);
      case LoyaltyTier.gold:
        return const Color(0xFFFFD700);
      case LoyaltyTier.platinum:
        return const Color(0xFFE5E4E2);
    }
  }

  void _showRegisterDialog() {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();

    Get.dialog(
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Daftar Pelanggan Baru',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Nama Lengkap',
                    filled: true,
                    fillColor: POSColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Nomor HP',
                    filled: true,
                    fillColor: POSColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Get.back(),
                        child: const Text('BATAL'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          if (nameController.text.isNotEmpty &&
                              phoneController.text.isNotEmpty) {
                            controller.registerNewCustomer(
                              nameController.text,
                              phoneController.text,
                            );
                            Get.back();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: POSColors.primary,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('DAFTAR'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
