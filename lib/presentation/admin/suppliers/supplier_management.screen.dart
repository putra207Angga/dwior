import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/utils/responsive_helper.dart';
import 'package:intl/intl.dart';
import 'package:dwior/presentation/admin/suppliers/supplier_form.screen.dart';

class SupplierController extends GetxController {
  final suppliers = <Supplier>[].obs;
  final purchaseOrders = <PurchaseOrder>[].obs;
  final selectedTab = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSuppliers();
    _loadPurchaseOrders();
  }

  void _loadSuppliers() {
    suppliers.value = [
      Supplier(
        id: '1',
        name: 'PT Sumber Makmur',
        contactPerson: 'Budi Santoso',
        phone: '021-12345678',
        email: 'budi@sumbermakmur.com',
        address: 'Jl. Industri No. 123, Jakarta',
        productCategories: ['Sayuran', 'Buah'],
        averageLeadTime: 2,
        qualityRating: 4.5,
        totalPurchases: 25000000,
        orderCount: 15,
      ),
      Supplier(
        id: '2',
        name: 'CV Daging Segar',
        contactPerson: 'Ahmad Wijaya',
        phone: '021-87654321',
        email: 'ahmad@dagingsegar.com',
        address: 'Jl. Pasar No. 45, Jakarta',
        productCategories: ['Daging', 'Ayam'],
        averageLeadTime: 1,
        qualityRating: 5.0,
        totalPurchases: 45000000,
        orderCount: 25,
      ),
      Supplier(
        id: '3',
        name: 'Toko Bumbu Nusantara',
        contactPerson: 'Siti Nurhaliza',
        phone: '021-55667788',
        email: 'siti@bumbunusantara.com',
        productCategories: ['Bumbu', 'Rempah'],
        averageLeadTime: 3,
        qualityRating: 4.0,
        totalPurchases: 12000000,
        orderCount: 20,
      ),
    ];
  }

  void addSupplier(Supplier supplier) {
    suppliers.add(supplier);
    suppliers.refresh();
  }

  void updateSupplier(Supplier old, Supplier updated) {
    final index = suppliers.indexOf(old);
    if (index != -1) {
      suppliers[index] = updated;
      suppliers.refresh();
    }
  }

  void removeSupplier(Supplier supplier) {
    suppliers.remove(supplier);
    suppliers.refresh();
  }

  void _loadPurchaseOrders() {
    purchaseOrders.value = [
      PurchaseOrder(
        id: 'PO001',
        supplierId: '1',
        supplierName: 'PT Sumber Makmur',
        items: [
          POItem(
            productId: 'p1',
            productName: 'Tomat',
            quantity: 50,
            unit: 'kg',
            unitPrice: 15000,
          ),
          POItem(
            productId: 'p2',
            productName: 'Bawang Merah',
            quantity: 30,
            unit: 'kg',
            unitPrice: 35000,
          ),
        ],
        status: POStatus.sent,
        totalAmount: 1800000,
        expectedDeliveryDate: DateTime.now().add(const Duration(days: 2)),
        createdBy: 'Admin',
      ),
      PurchaseOrder(
        id: 'PO002',
        supplierId: '2',
        supplierName: 'CV Daging Segar',
        items: [
          POItem(
            productId: 'p3',
            productName: 'Daging Sapi',
            quantity: 20,
            unit: 'kg',
            unitPrice: 120000,
          ),
        ],
        status: POStatus.confirmed,
        totalAmount: 2400000,
        expectedDeliveryDate: DateTime.now().add(const Duration(days: 1)),
        createdBy: 'Admin',
      ),
    ];
  }

  int get activeSuppliers => suppliers.where((s) => s.isActive).length;
  double get totalPurchaseValue =>
      suppliers.fold(0, (sum, s) => sum + s.totalPurchases);
}

class SupplierManagementScreen extends GetView<SupplierController> {
  const SupplierManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Premium Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: POSColors.accentGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.local_shipping_rounded,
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
                      'Manajemen Supplier',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width < 900
                            ? 20
                            : 24,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Kelola supplier dan purchase order',
                      style: TextStyle(
                        color: POSColors.textSecondary,
                        fontSize: MediaQuery.of(context).size.width < 900
                            ? 11
                            : 14,
                      ),
                    ),
                  ],
                ),
              ),
              if (MediaQuery.of(context).size.width >= 900) ...[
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
                      Container(width: 1, height: 32, color: POSColors.border),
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

          // Stats Section
          Obx(() {
            final isMobile = ResponsiveHelper.isMobile(context);
            if (isMobile) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildStatCard(
                      'Total Supplier',
                      controller.suppliers.length.toString(),
                      Icons.store,
                      POSColors.primary,
                      width: 200,
                    ),
                    const SizedBox(width: 16),
                    _buildStatCard(
                      'Aktif',
                      controller.activeSuppliers.toString(),
                      Icons.check_circle,
                      POSColors.success,
                      width: 200,
                    ),
                    const SizedBox(width: 16),
                    _buildStatCard(
                      'Pembelian (M)',
                      'Rp${(controller.totalPurchaseValue / 1000000).toStringAsFixed(1)}',
                      Icons.payments_rounded,
                      POSColors.accent,
                      width: 200,
                    ),
                  ],
                ),
              );
            }
            return Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Supplier',
                    controller.suppliers.length.toString(),
                    Icons.store,
                    POSColors.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Aktif',
                    controller.activeSuppliers.toString(),
                    Icons.check_circle,
                    POSColors.success,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Total Pembelian',
                    'Rp${(controller.totalPurchaseValue / 1000000).toStringAsFixed(1)}M',
                    Icons.payments_rounded,
                    POSColors.accent,
                  ),
                ),
              ],
            );
          }),
          const SizedBox(height: 32),

          // Action Bar & Custom Tabs
          // Action Bar & Custom Tabs
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: POSColors.softShadow,
                  ),
                  child: Row(
                    children: [
                      _buildCustomTab('Supplier', Icons.business_rounded, 0),
                      _buildCustomTab('Orders', Icons.receipt_long_rounded, 1),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  Get.dialog(
                    Dialog(
                      backgroundColor: Colors.transparent,
                      insetPadding: EdgeInsets.symmetric(
                        horizontal: MediaQuery.of(context).size.width < 900
                            ? 20
                            : 60,
                        vertical: MediaQuery.of(context).size.width < 900
                            ? 20
                            : 40,
                      ),
                      child: Container(
                        width: 800,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                        ),
                        child: const SupplierFormScreen(),
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    gradient: POSColors.primaryGradient,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: POSColors.softShadow,
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.add_rounded, color: Colors.white, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Content Area
          Obx(() {
            return controller.selectedTab.value == 0
                ? _buildSupplierList()
                : _buildPurchaseOrderList();
          }),
        ],
      ),
    );
  }

  Widget _buildCustomTab(String label, IconData icon, int index) {
    return Expanded(
      child: Obx(() {
        final isSelected = controller.selectedTab.value == index;
        return GestureDetector(
          onTap: () => controller.selectedTab.value = index,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? POSColors.primary.withValues(alpha: 0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: isSelected
                      ? POSColors.primary
                      : POSColors.textSecondary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isSelected
                        ? POSColors.primary
                        : POSColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color, {
    double? width,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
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

  Widget _buildSupplierList() {
    return Obx(
      () => Column(
        children: controller.suppliers.map((supplier) {
          return _buildSupplierCard(supplier);
        }).toList(),
      ),
    );
  }

  Widget _buildSupplierCard(Supplier supplier) {
    return InkWell(
      onTap: () {
        Get.dialog(
          Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 60,
              vertical: 40,
            ),
            child: Container(
              width: 800,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
              ),
              child: SupplierFormScreen(supplier: supplier),
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: POSColors.softShadow,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    POSColors.primary.withValues(alpha: 0.15),
                    POSColors.primary.withValues(alpha: 0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.business_center_rounded,
                color: POSColors.primary,
                size: 32,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    supplier.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: POSColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    children: [
                      _buildMetaLabel(
                        Icons.person_outline,
                        supplier.contactPerson,
                        POSColors.textSecondary,
                      ),
                      _buildMetaLabel(
                        Icons.phone_outlined,
                        supplier.phone,
                        POSColors.textSecondary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 16,
                    runSpacing: 4,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              size: 14,
                              color: Colors.amber,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              supplier.qualityRating.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.amber,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildMetaLabel(
                        Icons.timer_outlined,
                        '${supplier.averageLeadTime} hari',
                        POSColors.textSubtle,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Rp${(supplier.totalPurchases / 1000000).toStringAsFixed(1)}M',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: POSColors.primary,
                  ),
                ),
                const Text(
                  'Total Beli',
                  style: TextStyle(fontSize: 10, color: POSColors.textSubtle),
                ),
                const SizedBox(height: 8),
                IconButton(
                  onPressed: () => controller.removeSupplier(supplier),
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: Colors.redAccent,
                    size: 20,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetaLabel(IconData icon, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: color.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }

  Widget _buildPurchaseOrderList() {
    return Obx(
      () => Column(
        children: controller.purchaseOrders.map((po) {
          return _buildPOCard(po);
        }).toList(),
      ),
    );
  }

  Widget _buildPOCard(PurchaseOrder po) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        children: [
          // PO Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: _getStatusColor(po.status).withValues(alpha: 0.05),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          po.id,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                            color: POSColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(
                              po.status,
                            ).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            po.status.displayName.toUpperCase(),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              color: _getStatusColor(po.status),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      po.supplierName,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: POSColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  'Rp${po.totalAmount.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: _getStatusColor(po.status),
                  ),
                ),
              ],
            ),
          ),
          // PO Items
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                ...po.items.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: POSColors.background,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.inventory_2_outlined,
                            size: 16,
                            color: POSColors.textSubtle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            item.productName,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: POSColors.textPrimary,
                            ),
                          ),
                        ),
                        Text(
                          '${item.quantity} ${item.unit}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            color: POSColors.primary,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                if (po.expectedDeliveryDate != null) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Divider(height: 1),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.local_shipping_outlined,
                        size: 16,
                        color: po.isOverdue
                            ? POSColors.error
                            : POSColors.textSubtle,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Estimasi Pengiriman:',
                        style: TextStyle(
                          fontSize: 12,
                          color: POSColors.textSubtle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        DateFormat(
                          'dd MMM yyyy',
                        ).format(po.expectedDeliveryDate!),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: po.isOverdue
                              ? POSColors.error
                              : POSColors.textPrimary,
                        ),
                      ),
                      if (po.isOverdue) ...[
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: POSColors.error.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'OVERDUE',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              color: POSColors.error,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(POStatus status) {
    switch (status) {
      case POStatus.draft:
        return const Color(0xFF9E9E9E);
      case POStatus.sent:
        return const Color(0xFF2196F3);
      case POStatus.confirmed:
        return const Color(0xFF4CAF50);
      case POStatus.partiallyReceived:
        return const Color(0xFFFF9800);
      case POStatus.received:
        return const Color(0xFF4CAF50);
      case POStatus.cancelled:
        return const Color(0xFFF44336);
    }
  }
}
