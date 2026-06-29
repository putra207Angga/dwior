import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/utils/responsive_helper.dart';
import 'package:intl/intl.dart';

class CustomerManagementController extends GetxController {
  final customers = <Customer>[].obs;
  final filteredCustomers = <Customer>[].obs;
  final selectedTier = Rx<LoyaltyTier?>(null);
  final selectedSegment = Rx<String?>(null);
  final searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCustomers();
  }

  void _loadCustomers() {
    // Mock data - in production, load from Hive
    customers.value = [
      Customer(
        id: '1',
        name: 'Budi Santoso',
        phone: '08123456789',
        email: 'budi@email.com',
        tier: LoyaltyTier.gold,
        points: 7500,
        joinDate: DateTime(2024, 1, 15),
        totalSpent: 2500000,
        orderHistory: ['order1', 'order2', 'order3'],
      ),
      Customer(
        id: '2',
        name: 'Siti Nurhaliza',
        phone: '08198765432',
        email: 'siti@email.com',
        tier: LoyaltyTier.platinum,
        points: 18000,
        joinDate: DateTime(2023, 6, 10),
        totalSpent: 5000000,
        orderHistory: List.generate(25, (i) => 'order$i'),
      ),
      Customer(
        id: '3',
        name: 'Ahmad Wijaya',
        phone: '08567891234',
        tier: LoyaltyTier.silver,
        points: 2500,
        joinDate: DateTime(2025, 3, 20),
        totalSpent: 750000,
        orderHistory: ['order1', 'order2'],
      ),
      Customer(
        id: '4',
        name: 'Dewi Lestari',
        phone: '08234567890',
        tier: LoyaltyTier.gold,
        points: 6200,
        joinDate: DateTime(2024, 8, 5),
        totalSpent: 1800000,
        orderHistory: List.generate(12, (i) => 'order$i'),
      ),
      Customer(
        id: '5',
        name: 'Rudi Hartono',
        phone: '08345678901',
        tier: LoyaltyTier.bronze,
        points: 450,
        joinDate: DateTime(2025, 11, 1),
        totalSpent: 250000,
        orderHistory: ['order1'],
      ),
    ];

    filterCustomers();
  }

  void filterCustomers() {
    var filtered = customers.where((customer) {
      if (selectedTier.value != null && customer.tier != selectedTier.value) {
        return false;
      }
      if (selectedSegment.value != null &&
          customer.customerSegment != selectedSegment.value) {
        return false;
      }
      if (searchQuery.value.isNotEmpty) {
        return customer.name.toLowerCase().contains(
              searchQuery.value.toLowerCase(),
            ) ||
            (customer.phone?.contains(searchQuery.value) ?? false);
      }
      return true;
    }).toList();

    // Sort by total spent (highest first)
    filtered.sort((a, b) => b.totalSpent.compareTo(a.totalSpent));

    filteredCustomers.value = filtered;
  }

  int get totalCustomers => customers.length;
  int get bronzeCount =>
      customers.where((c) => c.tier == LoyaltyTier.bronze).length;
  int get silverCount =>
      customers.where((c) => c.tier == LoyaltyTier.silver).length;
  int get goldCount =>
      customers.where((c) => c.tier == LoyaltyTier.gold).length;
  int get platinumCount =>
      customers.where((c) => c.tier == LoyaltyTier.platinum).length;
}

class CustomerManagementScreen extends GetView<CustomerManagementController> {
  const CustomerManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Scaffold(
      backgroundColor: POSColors.background,
      body: Padding(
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
                    Icons.people_rounded,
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
                        'Manajemen Pelanggan',
                        style: TextStyle(
                          fontSize: isMobile ? 20 : 24,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      const Text(
                        'Kelola database pelanggan dan program loyalitas',
                        style: TextStyle(color: POSColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                if (!isMobile) ...[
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
                        Container(
                          width: 1,
                          height: 32,
                          color: POSColors.border,
                        ),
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

            // Stats
            Obx(() {
              final useScrollStats = MediaQuery.of(context).size.width < 900;
              if (useScrollStats) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildStatCard(
                        'Total',
                        controller.totalCustomers.toString(),
                        POSColors.primary,
                        width: 120,
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        'Bronze',
                        controller.bronzeCount.toString(),
                        const Color(0xFFCD7F32),
                        width: 120,
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        'Silver',
                        controller.silverCount.toString(),
                        const Color(0xFFC0C0C0),
                        width: 120,
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        'Gold',
                        controller.goldCount.toString(),
                        const Color(0xFFFFD700),
                        width: 120,
                      ),
                      const SizedBox(width: 12),
                      _buildStatCard(
                        'Platinum',
                        controller.platinumCount.toString(),
                        const Color(0xFFE5E4E2),
                        width: 120,
                      ),
                    ],
                  ),
                );
              }
              return Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      'Total',
                      controller.totalCustomers.toString(),
                      POSColors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Bronze',
                      controller.bronzeCount.toString(),
                      const Color(0xFFCD7F32),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Silver',
                      controller.silverCount.toString(),
                      const Color(0xFFC0C0C0),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Gold',
                      controller.goldCount.toString(),
                      const Color(0xFFFFD700),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStatCard(
                      'Platinum',
                      controller.platinumCount.toString(),
                      const Color(0xFFE5E4E2),
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 24),

            // Filters
            if (isMobile) ...[
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: POSColors.border),
                    ),
                    child: TextField(
                      onChanged: (v) {
                        controller.searchQuery.value = v;
                        controller.filterCustomers();
                      },
                      decoration: const InputDecoration(
                        hintText: 'Cari nama atau nomor HP...',
                        prefixIcon: Icon(
                          Icons.search,
                          color: POSColors.primary,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: POSColors.border),
                          ),
                          child: Obx(
                            () => DropdownButton<LoyaltyTier?>(
                              value: controller.selectedTier.value,
                              hint: const Text('Tier'),
                              isExpanded: true,
                              underline: const SizedBox(),
                              items: [
                                const DropdownMenuItem(
                                  value: null,
                                  child: Text('Semua Tier'),
                                ),
                                ...LoyaltyTier.values.map((tier) {
                                  return DropdownMenuItem(
                                    value: tier,
                                    child: Text(tier.displayName),
                                  );
                                }),
                              ],
                              onChanged: (value) {
                                controller.selectedTier.value = value;
                                controller.filterCustomers();
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: POSColors.border),
                          ),
                          child: Obx(
                            () => DropdownButton<String?>(
                              value: controller.selectedSegment.value,
                              hint: const Text('Segmen'),
                              isExpanded: true,
                              underline: const SizedBox(),
                              items: const [
                                DropdownMenuItem(
                                  value: null,
                                  child: Text('Semua Segmen'),
                                ),
                                DropdownMenuItem(
                                  value: "Champion",
                                  child: Text('Champion'),
                                ),
                                DropdownMenuItem(
                                  value: "Loyalist",
                                  child: Text('Loyalist'),
                                ),
                                DropdownMenuItem(
                                  value: "At Risk",
                                  child: Text('At Risk'),
                                ),
                                DropdownMenuItem(
                                  value: "Hibernating",
                                  child: Text('Hibernating'),
                                ),
                              ],
                              onChanged: (value) {
                                controller.selectedSegment.value = value;
                                controller.filterCustomers();
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ] else ...[
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: POSColors.border),
                      ),
                      child: TextField(
                        onChanged: (v) {
                          controller.searchQuery.value = v;
                          controller.filterCustomers();
                        },
                        decoration: const InputDecoration(
                          hintText: 'Cari nama atau nomor HP...',
                          prefixIcon: Icon(
                            Icons.search,
                            color: POSColors.primary,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: POSColors.border),
                      ),
                      child: Obx(
                        () => DropdownButton<LoyaltyTier?>(
                          value: controller.selectedTier.value,
                          hint: const Text('Tier'),
                          isExpanded: true,
                          underline: const SizedBox(),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('Semua Tier'),
                            ),
                            ...LoyaltyTier.values.map((tier) {
                              return DropdownMenuItem(
                                value: tier,
                                child: Text(tier.displayName),
                              );
                            }),
                          ],
                          onChanged: (value) {
                            controller.selectedTier.value = value;
                            controller.filterCustomers();
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: POSColors.border),
                      ),
                      child: Obx(
                        () => DropdownButton<String?>(
                          value: controller.selectedSegment.value,
                          hint: const Text('Segmen'),
                          isExpanded: true,
                          underline: const SizedBox(),
                          items: const [
                            DropdownMenuItem(
                              value: null,
                              child: Text('Semua Segmen'),
                            ),
                            DropdownMenuItem(
                              value: "Champion",
                              child: Text('Champion'),
                            ),
                            DropdownMenuItem(
                              value: "Loyalist",
                              child: Text('Loyalist'),
                            ),
                            DropdownMenuItem(
                              value: "At Risk",
                              child: Text('At Risk'),
                            ),
                            DropdownMenuItem(
                              value: "Hibernating",
                              child: Text('Hibernating'),
                            ),
                          ],
                          onChanged: (value) {
                            controller.selectedSegment.value = value;
                            controller.filterCustomers();
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 24),

            // Customer List
            Expanded(
              child: Obx(() {
                if (controller.filteredCustomers.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 64,
                          color: POSColors.textSubtle,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Belum ada pelanggan',
                          style: TextStyle(
                            fontSize: 18,
                            color: POSColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: controller.filteredCustomers.length,
                  itemBuilder: (context, index) {
                    final customer = controller.filteredCustomers[index];
                    return _buildCustomerCard(customer, isMobile);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    Color color, {
    double? width,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: POSColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerCard(Customer customer, bool isMobile) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
        border: Border.all(
          color: _getTierColor(customer.tier).withValues(alpha: 0.2),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            backgroundColor: _getTierColor(customer.tier),
            radius: 32,
            child: Text(
              customer.name[0].toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
          const SizedBox(width: 16),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  children: [
                    Text(
                      customer.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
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
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: POSColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: POSColors.primary.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Text(
                        customer.customerSegment.toUpperCase(),
                        style: const TextStyle(
                          color: POSColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  customer.phone ?? '-',
                  style: const TextStyle(
                    fontSize: 14,
                    color: POSColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  children: [
                    Icon(
                      Icons.stars,
                      size: 16,
                      color: _getTierColor(customer.tier),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${customer.points} poin',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: _getTierColor(customer.tier),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.shopping_bag,
                      size: 16,
                      color: POSColors.textSubtle,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${customer.orderHistory.length} pesanan',
                      style: const TextStyle(
                        fontSize: 13,
                        color: POSColors.textSubtle,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: POSColors.textSubtle,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Sejak ${DateFormat('MMM yyyy').format(customer.joinDate)}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: POSColors.textSubtle,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.history_rounded,
                      size: 16,
                      color: POSColors.textSubtle,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      customer.lastVisitDate != null
                          ? 'Terakhir: ${DateFormat('dd MMM').format(customer.lastVisitDate!)}'
                          : 'Belum pernah',
                      style: const TextStyle(
                        fontSize: 13,
                        color: POSColors.textSubtle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildLoyaltyProgress(customer, isMobile),
              ],
            ),
          ),

          // Stats
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Rp${customer.totalSpent.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: POSColors.primary,
                ),
              ),
              const Text(
                'Total Belanja',
                style: TextStyle(fontSize: 11, color: POSColors.textSecondary),
              ),
              const SizedBox(height: 8),
              PressableScale(
                onTap: () => _showCustomerDetail(customer),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: POSColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Detail',
                    style: TextStyle(
                      color: POSColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLoyaltyProgress(Customer customer, bool isMobile) {
    int nextTierPoints = 0;
    String nextTierName = "";
    if (customer.tier == LoyaltyTier.bronze) {
      nextTierPoints = LoyaltyTier.silver.minPoints;
      nextTierName = "Silver";
    } else if (customer.tier == LoyaltyTier.silver) {
      nextTierPoints = LoyaltyTier.gold.minPoints;
      nextTierName = "Gold";
    } else if (customer.tier == LoyaltyTier.gold) {
      nextTierPoints = LoyaltyTier.platinum.minPoints;
      nextTierName = "Platinum";
    }

    if (nextTierPoints == 0) return const SizedBox();

    double progress = (customer.points / nextTierPoints).clamp(0, 1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              !isMobile ? 'Progres ke $nextTierName' : nextTierName,
              style: const TextStyle(fontSize: 10, color: POSColors.textSubtle),
            ),
            Text(
              '${customer.points} / $nextTierPoints Poin',
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: POSColors.primary.withValues(alpha: 0.05),
            valueColor: const AlwaysStoppedAnimation<Color>(POSColors.primary),
            minHeight: 4,
          ),
        ),
      ],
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

  void _showCustomerDetail(Customer customer) {
    Get.dialog(
      Center(
        child: Container(
          width: 600,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                backgroundColor: _getTierColor(customer.tier),
                radius: 48,
                child: Text(
                  customer.name[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 36,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                customer.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: _getTierColor(customer.tier),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${customer.tier.displayName} Member',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _buildDetailStat(
                      'Points',
                      customer.points.toString(),
                      Icons.stars,
                    ),
                  ),
                  Expanded(
                    child: _buildDetailStat(
                      'Pesanan',
                      customer.orderHistory.length.toString(),
                      Icons.shopping_bag,
                    ),
                  ),
                  Expanded(
                    child: _buildDetailStat(
                      'Total Belanja',
                      'Rp${(customer.totalSpent / 1000000).toStringAsFixed(1)}M',
                      Icons.attach_money,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Get.back(),
                  child: const Text('TUTUP'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: POSColors.primary, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: POSColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: POSColors.textSecondary),
        ),
      ],
    );
  }
}
