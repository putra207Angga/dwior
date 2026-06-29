// ignore_for_file: unnecessary_string_interpolations

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/controllers/admin.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:dwior/presentation/admin/widgets/sales_chart.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/utils/formatter.dart';
import 'package:dwior/presentation/admin/crm/loyalty_config.screen.dart';
import 'package:dwior/presentation/admin/inventory/inventory_form.screen.dart';
import 'package:dwior/presentation/admin/employees/employee_form.screen.dart';
import 'package:dwior/presentation/admin/tables/table_management.screen.dart';
import 'package:dwior/presentation/admin/reservations/reservation.screen.dart';
import 'package:dwior/presentation/admin/crm/crm_dashboard.screen.dart';
import 'package:dwior/presentation/admin/branches/multi_branch_dashboard.screen.dart';
import 'package:dwior/presentation/admin/reports/reports.screen.dart';
import 'package:dwior/presentation/admin/promotions/promo_list.screen.dart';
import 'package:dwior/presentation/admin/customers/customer_management.screen.dart';
import 'package:dwior/presentation/admin/suppliers/supplier_management.screen.dart';
import 'package:dwior/infrastructure/theme/utils/responsive_helper.dart';

class AdminScreen extends GetView<AdminController> {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = ResponsiveHelper.isMobile(context);

        return Scaffold(
          backgroundColor: POSColors.background,
          appBar: isMobile
              ? AppBar(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  leading: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: POSColors.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.store_rounded,
                        color: POSColors.primary,
                        size: 20,
                      ),
                    ),
                  ),
                  title: Obx(() {
                    return Text(
                      _getMenuTitle(controller.currentMenu.value),
                      style: const TextStyle(
                        color: POSColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    );
                  }),
                  centerTitle: false,
                )
              : null,
          bottomNavigationBar: isMobile
              ? Obx(() {
                  final menu = controller.currentMenu.value;
                  int currentIndex = 3;
                  if (menu == AdminMenu.dashboard) {
                    currentIndex = 0;
                  } else if (menu == AdminMenu.transactions) {
                    currentIndex = 1;
                  } else if (menu == AdminMenu.customers) {
                    currentIndex = 2;
                  }

                  return BottomNavigationBar(
                    currentIndex: currentIndex,
                    type: BottomNavigationBarType.fixed,
                    backgroundColor: Colors.white,
                    selectedItemColor: POSColors.primary,
                    unselectedItemColor: POSColors.textSecondary,
                    selectedLabelStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    unselectedLabelStyle: const TextStyle(
                      fontSize: 12,
                    ),
                    elevation: 10,
                    onTap: (index) {
                      if (index == 0) {
                        controller.currentMenu.value = AdminMenu.dashboard;
                      } else if (index == 1) {
                        controller.currentMenu.value = AdminMenu.transactions;
                      } else if (index == 2) {
                        controller.currentMenu.value = AdminMenu.customers;
                      } else if (index == 3) {
                        controller.currentMenu.value = AdminMenu.more;
                      }
                    },
                    items: const [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.dashboard_rounded),
                        activeIcon: Icon(Icons.dashboard_rounded),
                        label: 'Home',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.receipt_long_rounded),
                        activeIcon: Icon(Icons.receipt_long_rounded),
                        label: 'Transaksi',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.groups_rounded),
                        activeIcon: Icon(Icons.groups_rounded),
                        label: 'Pelanggan',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(Icons.grid_view_rounded),
                        activeIcon: Icon(Icons.grid_view_rounded),
                        label: 'Lainnya',
                      ),
                    ],
                  );
                })
              : null,
          body: isMobile
              ? Obx(() {
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.02, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    ),
                    child: _buildCurrentView(context),
                  );
                })
              : Row(
                  children: [
                    // Premium Sidebar (Desktop only)
                    _buildSidebar(context),

                    Expanded(
                      child: Obx(() {
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          transitionBuilder: (child, animation) =>
                              FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: Tween<Offset>(
                                    begin: const Offset(0.02, 0),
                                    end: Offset.zero,
                                  ).animate(animation),
                                  child: child,
                                ),
                              ),
                          child: _buildCurrentView(context),
                        );
                      }),
                    ),
                  ],
                ),
        );
      },
    );
  }

  String _getMenuTitle(AdminMenu menu) {
    switch (menu) {
      case AdminMenu.dashboard:
        return 'Dashboard';
      case AdminMenu.inventory:
        return 'Inventory';
      case AdminMenu.transactions:
        return 'Transactions';
      case AdminMenu.employees:
        return 'Employees';
      case AdminMenu.promotions:
        return 'Promotions';
      case AdminMenu.crmDashboard:
        return 'CRM Dashboard';
      case AdminMenu.customers:
        return 'Customers';
      case AdminMenu.loyaltyConfig:
        return 'Loyalty Config';
      case AdminMenu.assets:
        return 'Assets';
      case AdminMenu.bookings:
        return 'Bookings';
      case AdminMenu.suppliers:
        return 'Suppliers';
      case AdminMenu.branches:
        return 'Branches';
      case AdminMenu.reports:
        return 'Reports';
      case AdminMenu.more:
        return 'Menu Lainnya';
    }
  }


  Widget _buildCurrentView(BuildContext context) {
    switch (controller.currentMenu.value) {
      case AdminMenu.dashboard:
        return _buildDashboardView(context, key: const ValueKey("dashboard"));
      case AdminMenu.inventory:
        return _buildInventoryView(context, key: const ValueKey("inventory"));
      case AdminMenu.transactions:
        return _buildTransactionsView(
          context,
          key: const ValueKey("transactions"),
        );
      case AdminMenu.employees:
        return _buildEmployeesView(context, key: const ValueKey("employees"));
      case AdminMenu.promotions:
        return const PromoListScreen(key: ValueKey("promotions"));
      case AdminMenu.crmDashboard:
        return const CRMDashboardScreen(key: ValueKey("crm_dashboard"));
      case AdminMenu.customers:
        return const CustomerManagementScreen(key: ValueKey("customers"));
      case AdminMenu.loyaltyConfig:
        return const LoyaltyConfigScreen(key: ValueKey("loyalty_config"));
      case AdminMenu.assets:
        return const ResourceManagementScreen(key: ValueKey("assets"));
      case AdminMenu.bookings:
        return const BookingScreen(key: ValueKey("bookings"));
      case AdminMenu.suppliers:
        return const SupplierManagementScreen(key: ValueKey("suppliers"));
      case AdminMenu.branches:
        return const MultiBranchDashboard(key: ValueKey("branches"));
      case AdminMenu.reports:
        return const ReportsScreen(key: ValueKey("reports"));
      case AdminMenu.more:
        return _buildMoreGridView(context, key: const ValueKey("more"));
    }
  }

  Widget _buildMoreGridView(BuildContext context, {Key? key}) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final items = [
      _MoreMenuItem(
        menu: AdminMenu.inventory,
        title: 'Inventaris',
        subtitle: 'Kelola stok & bahan',
        icon: Icons.inventory_2_rounded,
        color: const Color(0xFF3F51B5),
      ),
      _MoreMenuItem(
        menu: AdminMenu.employees,
        title: 'Karyawan',
        subtitle: 'Kelola tim & akses',
        icon: Icons.people_rounded,
        color: const Color(0xFFE91E63),
      ),
      _MoreMenuItem(
        menu: AdminMenu.promotions,
        title: 'Promo',
        subtitle: 'Diskon & voucher',
        icon: Icons.local_offer_rounded,
        color: const Color(0xFFFF9800),
      ),
      _MoreMenuItem(
        menu: AdminMenu.crmDashboard,
        title: 'CRM Analitik',
        subtitle: 'Dashboard pelanggan',
        icon: Icons.analytics_rounded,
        color: const Color(0xFF009688),
      ),
      _MoreMenuItem(
        menu: AdminMenu.loyaltyConfig,
        title: 'Loyalty',
        subtitle: 'Tier & poin belanja',
        icon: Icons.card_giftcard_rounded,
        color: const Color(0xFF9C27B0),
      ),
      _MoreMenuItem(
        menu: AdminMenu.assets,
        title: 'Meja & Aset',
        subtitle: 'Layout & lantai',
        icon: Icons.table_restaurant_rounded,
        color: const Color(0xFF795548),
      ),
      _MoreMenuItem(
        menu: AdminMenu.bookings,
        title: 'Reservasi',
        subtitle: 'Pemesanan meja',
        icon: Icons.event_seat_rounded,
        color: const Color(0xFF673AB7),
      ),
      _MoreMenuItem(
        menu: AdminMenu.suppliers,
        title: 'Supplier',
        subtitle: 'Rantai pasokan',
        icon: Icons.local_shipping_rounded,
        color: const Color(0xFF4CAF50),
      ),
      _MoreMenuItem(
        menu: AdminMenu.branches,
        title: 'Cabang',
        subtitle: 'Multi-outlet',
        icon: Icons.account_tree_rounded,
        color: const Color(0xFF607D8B),
      ),
      _MoreMenuItem(
        menu: AdminMenu.reports,
        title: 'Laporan',
        subtitle: 'Analitik & keuangan',
        icon: Icons.assessment_rounded,
        color: const Color(0xFF03A9F4),
      ),
    ];

    return Container(
      key: key,
      color: POSColors.background,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 20 : 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildViewHeader(
              context,
              'Menu Lainnya',
              'Akses modul manajemen dan pengaturan POS',
              icon: Icons.grid_view_rounded,
            ),
            const SizedBox(height: 32),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isMobile ? 2 : 4,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: isMobile ? 1.05 : 1.2,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return PressableScale(
                  onTap: () => controller.currentMenu.value = item.menu,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: POSColors.softShadow,
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: item.color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            item.icon,
                            color: item.color,
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: POSColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: POSColors.textSubtle,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 280,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
            child: Row(
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: POSColors.primary.withValues(alpha: 0.1),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                    border: Border.all(
                      color: POSColors.primary.withValues(alpha: 0.05),
                    ),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/logo_dwior.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "MANAGEMENT",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        color: POSColors.textPrimary,
                        letterSpacing: 1,
                      ),
                    ),
                    Text(
                      "SYSTEM",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: POSColors.textSubtle,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 0),
              child: Column(
                children: [
                  _buildMenuItem(
                    AdminMenu.dashboard,
                    Icons.dashboard_rounded,
                    "Ringkasan Dashboard",
                  ),
                  _buildMenuItem(
                    AdminMenu.inventory,
                    Icons.inventory_2_rounded,
                    "Manajemen Stok",
                  ),
                  _buildMenuItem(
                    AdminMenu.transactions,
                    Icons.history_rounded,
                    "Riwayat Penjualan",
                  ),
                  _buildMenuItem(
                    AdminMenu.employees,
                    Icons.people_rounded,
                    "Daftar Karyawan",
                  ),
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "ENGAGEMENT & CRM",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2,
                          color: POSColors.textSubtle,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildMenuItem(
                    AdminMenu.crmDashboard,
                    Icons.hub_rounded,
                    "CRM Dashboard",
                  ),
                  _buildMenuItem(
                    AdminMenu.customers,
                    Icons.people_alt_rounded,
                    "Database Member",
                  ),
                  _buildMenuItem(
                    AdminMenu.loyaltyConfig,
                    Icons.stars_rounded,
                    "Program Loyalitas",
                  ),
                  _buildMenuItem(
                    AdminMenu.promotions,
                    Icons.local_offer_rounded,
                    "Promo & Bulk Blast",
                  ),
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "ENTERPRISE",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2,
                          color: POSColors.textSubtle,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildMenuItem(
                    AdminMenu.suppliers,
                    Icons.local_shipping_rounded,
                    "Supplier",
                  ),
                  _buildMenuItem(
                    AdminMenu.assets,
                    Icons.grid_view_rounded,
                    "Aset & Unit",
                  ),
                  _buildMenuItem(
                    AdminMenu.bookings,
                    Icons.event_note_rounded,
                    "Pemesanan",
                  ),
                  _buildMenuItem(
                    AdminMenu.branches,
                    Icons.store_rounded,
                    "Multi-Cabang",
                  ),
                  _buildMenuItem(
                    AdminMenu.reports,
                    Icons.assessment_rounded,
                    "Laporan",
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: POSColors.background,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: POSColors.primary.withValues(alpha: 0.1),
                    backgroundImage: const AssetImage(
                      'assets/images/logo_company.jpg',
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Pengguna Admin",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          "Super Admin",
                          style: TextStyle(
                            fontSize: 11,
                            color: POSColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  PressableScale(
                    onTap: () {
                      HapticFeedback.heavyImpact();
                      Get.offAllNamed('/login');
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.logout_rounded,
                        size: 18,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildMenuItem(AdminMenu menu, IconData icon, String label) {
    return Obx(() {
      bool isSelected = controller.currentMenu.value == menu;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        child: PressableScale(
          onTap: () => controller.changeMenu(menu),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: isSelected
                  ? POSColors.primary.withValues(alpha: 0.08)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              border: isSelected
                  ? Border.all(color: POSColors.primary.withValues(alpha: 0.1))
                  : null,
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: isSelected
                      ? POSColors.primary
                      : POSColors.textSecondary.withValues(alpha: 0.7),
                ),
                const SizedBox(width: 16),
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected
                        ? POSColors.primary
                        : POSColors.textSecondary,
                    fontWeight: isSelected ? FontWeight.w900 : FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                if (isSelected) ...[
                  const Spacer(),
                  const CircleAvatar(
                    radius: 3,
                    backgroundColor: POSColors.primary,
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    });
  }

  // --- VIEW: DASHBOARD ---
  Widget _buildDashboardView(BuildContext context, {Key? key}) {
    final isMobile = ResponsiveHelper.isMobile(context);
    return SingleChildScrollView(
      key: key,
      padding: EdgeInsets.all(isMobile ? 20 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildViewHeader(
            context,
            "Ringkasan Dashboard",
            "Performa bisnis waktu nyata",
            icon: Icons.analytics_rounded,
          ),
          const SizedBox(height: 32),
          _buildStatCards(context),
          const SizedBox(height: 48),
          _buildSectionHeader(
            "Performa Finansial",
            "Tren pendapatan mingguan dan proyeksi",
            targetMenu: AdminMenu.transactions,
          ),
          const SizedBox(height: 24),
          Container(
            padding: EdgeInsets.all(isMobile ? 16 : 32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(isMobile ? 20 : 30),
              boxShadow: POSColors.softShadow,
            ),
            child: SizedBox(
              height: 300,
              child: SalesChart(data: controller.weeklySales.toList()),
            ),
          ),
          const SizedBox(height: 48),
          _buildSectionHeader(
            "Peringatan Stok Rendah",
            "Item yang memerlukan pengisian segera",
            targetMenu: AdminMenu.inventory,
          ),
          const SizedBox(height: 16),
          _buildInventoryTable(context, limit: 3),
        ],
      ),
    );
  }

  // --- VIEW: INVENTORY ---
  Widget _buildInventoryView(BuildContext context, {Key? key}) {
    final isMobile = ResponsiveHelper.isMobile(context);
    return Padding(
      key: key,
      padding: EdgeInsets.all(isMobile ? 20 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildViewHeader(
            context,
            "Pusat Inventaris",
            "Kelola bahan baku dan perlengkapan",
            icon: Icons.inventory_2_rounded,
            action: _buildHeaderAction(
              isMobile ? "Item" : "Tambah Item",
              Icons.add_box_rounded,
              () => _showFormDialog(const InventoryFormScreen()),
            ),
          ),
          const SizedBox(height: 32),
          Expanded(child: _buildInventoryTable(context)),
        ],
      ),
    );
  }

  // --- VIEW: TRANSACTIONS ---
  Widget _buildTransactionsView(BuildContext context, {Key? key}) {
    final isMobile = ResponsiveHelper.isMobile(context);
    return Padding(
      key: key,
      padding: EdgeInsets.all(isMobile ? 20 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildViewHeader(
            context,
            "Riwayat Transaksi",
            "Catatan semua pesanan yang diproses",
            icon: Icons.receipt_long_rounded,
          ),
          const SizedBox(height: 32),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: POSColors.softShadow,
              ),
              child: Obx(() {
                if (controller.allTransactions.isEmpty) {
                  return const Center(
                    child: Text("Belum ada transaksi yang tercatat."),
                  );
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(24),
                  itemCount: controller.allTransactions.length,
                  separatorBuilder: (context, index) =>
                      const Divider(height: 32),
                  itemBuilder: (context, index) {
                    final order = controller.allTransactions[index];
                    return _buildTransactionRow(order);
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionRow(Order order) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: POSColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.receipt_long_rounded,
            color: POSColors.primary,
            size: 20,
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Pesanan #${order.id}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                "${order.timestamp.day}/${order.timestamp.month} - ${order.items.length} produk",
                style: const TextStyle(
                  color: POSColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            order.customerName ?? "Pelanggan",
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        Expanded(
          child: Text(
            POSFormatter.formatCurrency(order.totalAmount),
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              color: POSColors.primary,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }

  // --- VIEW: EMPLOYEES ---
  Widget _buildEmployeesView(BuildContext context, {Key? key}) {
    final isMobile = ResponsiveHelper.isMobile(context);
    return Padding(
      key: key,
      padding: EdgeInsets.all(isMobile ? 20 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildViewHeader(
            context,
            "Direktori Tim",
            "Kelola akses sistem dan peran staf",
            icon: Icons.group_rounded,
            action: _buildHeaderAction(
              "Tambah Staf",
              Icons.add_rounded,
              () => _showFormDialog(const EmployeeFormScreen()),
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: Obx(
              () => GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isMobile
                      ? 1
                      : (ResponsiveHelper.isTablet(context) ? 2 : 3),
                  crossAxisSpacing: isMobile ? 16 : 24,
                  mainAxisSpacing: isMobile ? 16 : 24,
                  childAspectRatio: isMobile ? 3.5 : 2,
                ),
                itemCount: controller.employees.length,
                itemBuilder: (context, index) =>
                    _buildEmployeeCard(controller.employees[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmployeeCard(User user) {
    Color roleColor;
    String roleLabel;
    switch (user.role) {
      case UserRole.admin:
        roleColor = POSColors.accentBlue;
        roleLabel = "ADMIN";
        break;
      case UserRole.cashier:
        roleColor = POSColors.primary;
        roleLabel = "KASIR";
        break;
      case UserRole.chef:
        roleColor = POSColors.accentOrange;
        roleLabel = "PRODUKSI";
        break;
      case UserRole.owner:
        roleColor = Colors.purple;
        roleLabel = "PEMILIK";
        break;
      case UserRole.stockManager:
        roleColor = Colors.teal;
        roleLabel = "STOK";
        break;
    }

    return PressableScale(
      onTap: () => _showFormDialog(EmployeeFormScreen(employee: user)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: POSColors.softShadow,
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: roleColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(Icons.person_rounded, color: roleColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    user.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    roleLabel,
                    style: TextStyle(
                      color: roleColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 9,
                      letterSpacing: 1,
                    ),
                  ),
                  Text(
                    user.email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: POSColors.textSecondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => controller.removeEmployee(user),
              icon: Icon(
                Icons.delete_outline_rounded,
                color: Colors.red.withValues(alpha: 0.5),
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildViewHeader(
    BuildContext context,
    String title,
    String subtitle, {
    IconData? icon,
    Widget? action,
  }) {
    final isMobile = ResponsiveHelper.isMobile(context);
    return Row(
      children: [
        if (icon != null && !isMobile) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: POSColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: POSColors.primary, size: 28),
          ),
          const SizedBox(width: 20),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: isMobile ? 24 : 32,
                  fontWeight: FontWeight.w900,
                  color: POSColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: POSColors.textSecondary,
                  fontSize: isMobile ? 12 : 16,
                ),
              ),
            ],
          ),
        ),
        if (!isMobile) ...[
          const SizedBox(width: 16),
          _buildLocationIndicator(),
        ],
        if (action != null) ...[const SizedBox(width: 16), action],
      ],
    );
  }

  Widget _buildLocationIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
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
                  color: POSColors.primary,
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
            ),
            child: const Icon(
              Icons.store_rounded,
              color: POSColors.primary,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderAction(String label, IconData icon, VoidCallback onTap) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          gradient: POSColors.primaryGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: POSColors.softShadow,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFormDialog(Widget form) {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 60, vertical: 40),
        child: Container(
          width: 800,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 30,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: form,
        ),
      ),
      transitionCurve: Curves.easeOutQuint,
      transitionDuration: const Duration(milliseconds: 600),
    );
  }

  Widget _buildSectionHeader(
    String title,
    String subtitle, {
    AdminMenu? targetMenu,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subtitle,
                style: TextStyle(color: POSColors.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ),
        if (targetMenu != null)
          TextButton(
            onPressed: () => controller.changeMenu(targetMenu),
            child: const Text("Lihat Semua"),
          ),
      ],
    );
  }

  Widget _buildStatCards(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final isMobile = ResponsiveHelper.isMobile(context);
        final useVerticalLayout = isMobile || availableWidth < 800;

        return Obx(() {
          if (useVerticalLayout) {
            return Column(
              children: [
                _buildStatCard(
                  "Total Pendapatan",
                  POSFormatter.formatCurrency(controller.totalRevenue.value),
                  controller.revenueTrend.value,
                  POSColors.primary,
                  isMobile: true,
                  onTap: () => controller.changeMenu(AdminMenu.transactions),
                ),
                const SizedBox(height: 16),
                _buildStatCard(
                  "Penjualan Hari Ini",
                  controller.totalOrders.value.toString(),
                  controller.ordersTrend.value,
                  POSColors.accentBlue,
                  isMobile: true,
                  onTap: () => controller.changeMenu(AdminMenu.transactions),
                ),
                const SizedBox(height: 16),
                _buildStatCard(
                  "Performa",
                  "${controller.performanceScore.value}%",
                  controller.performanceTrend.value,
                  POSColors.primary,
                  isMobile: true,
                  onTap: () => controller.changeMenu(AdminMenu.dashboard),
                ),
              ],
            );
          }

          return Row(
            children: [
              _buildStatCard(
                "Total Pendapatan",
                POSFormatter.formatCurrency(controller.totalRevenue.value),
                controller.revenueTrend.value,
                POSColors.primary,
                onTap: () => controller.changeMenu(AdminMenu.transactions),
              ),
              const SizedBox(width: 24),
              _buildStatCard(
                "Penjualan Hari Ini",
                controller.totalOrders.value.toString(),
                controller.ordersTrend.value,
                POSColors.accentBlue,
                onTap: () => controller.changeMenu(AdminMenu.transactions),
              ),
              const SizedBox(width: 24),
              _buildStatCard(
                "Performa",
                "${controller.performanceScore.value}%",
                controller.performanceTrend.value,
                POSColors.primary,
                onTap: () => controller.changeMenu(AdminMenu.dashboard),
              ),
            ],
          );
        });
      },
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    String trend,
    Color color, {
    VoidCallback? onTap,
    bool isMobile = false,
  }) {
    bool isPrimary = color == POSColors.primary;
    Widget content = Container(
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        gradient: isPrimary ? POSColors.primaryGradient : null,
        color: isPrimary ? null : Colors.white,
        borderRadius: BorderRadius.circular(isMobile ? 24 : 30),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isPrimary
                  ? Colors.white.withValues(alpha: 0.8)
                  : POSColors.textSecondary,
              fontWeight: FontWeight.w500,
              fontSize: isMobile ? 12 : 14,
            ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: isMobile ? 28 : 36,
                    fontWeight: FontWeight.bold,
                    color: isPrimary ? Colors.white : POSColors.textPrimary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isPrimary
                      ? Colors.white.withValues(alpha: 0.2)
                      : color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      trend.startsWith('+')
                          ? Icons.trending_up_rounded
                          : (trend.contains('%')
                                ? Icons.trending_down_rounded
                                : Icons.star_rounded),
                      size: isMobile ? 12 : 14,
                      color: isPrimary ? Colors.white : color,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      trend,
                      style: TextStyle(
                        color: isPrimary ? Colors.white : color,
                        fontWeight: FontWeight.bold,
                        fontSize: isMobile ? 10 : 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (isMobile) {
      return PressableScale(onTap: onTap, child: content);
    }

    return Expanded(
      child: PressableScale(onTap: onTap, child: content),
    );
  }

  Widget _buildInventoryTable(BuildContext context, {int? limit}) {
    final isMobile = ResponsiveHelper.isMobile(context);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: Column(
        children: [
          if (!isMobile)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              decoration: BoxDecoration(
                color: POSColors.primary.withValues(alpha: 0.03),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Row(
                children: [
                  _tableHeader("Nama Item", flex: 2),
                  _tableHeader("Industri", flex: 1),
                  _tableHeader("Stok Saat Ini", flex: 1),
                  _tableHeader("Status", flex: 1),
                  _tableHeader("Aksi", width: 140),
                ],
              ),
            ),
          Obx(() {
            final items = limit != null
                ? controller.inventory.take(limit).toList()
                : controller.inventory;

            if (items.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(40),
                child: Center(
                  child: Text(
                    "Tidak ada item inventaris",
                    style: TextStyle(color: POSColors.textSecondary),
                  ),
                ),
              );
            }

            return Column(
              children: items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                bool isLow = (item.stock) <= (item.threshold);

                if (isMobile) {
                  return InkWell(
                    onTap: () =>
                        _showFormDialog(InventoryFormScreen(item: item)),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: POSColors.border.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: isLow
                                      ? Colors.red.withValues(alpha: 0.1)
                                      : Colors.green.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  isLow ? "Low" : "OK",
                                  style: TextStyle(
                                    color: isLow ? Colors.red : Colors.green,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${POSFormatter.formatNumber(item.stock)} ${item.unit}",
                                style: const TextStyle(
                                  color: POSColors.textSecondary,
                                  fontSize: 14,
                                ),
                              ),
                              Row(
                                children: [
                                  _actionIcon(
                                    Icons.add_circle_outline_rounded,
                                    () => controller.updateStock(item, 1),
                                    color: POSColors.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  _actionIcon(
                                    Icons.remove_circle_outline_rounded,
                                    () => controller.updateStock(item, -1),
                                    color: POSColors.accentOrange,
                                  ),
                                  const SizedBox(width: 8),
                                  _actionIcon(
                                    Icons.delete_outline_rounded,
                                    () => controller.removeInventoryItem(item),
                                    color: Colors.redAccent,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return InkWell(
                  onTap: () => _showFormDialog(InventoryFormScreen(item: item)),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: index % 2 == 0
                          ? Colors.transparent
                          : POSColors.background.withValues(alpha: 0.5),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            item.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: POSColors.primary.withValues(
                                    alpha: 0.1,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  "${item.industry ?? 'retail'}".toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w900,
                                    color: POSColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            "${POSFormatter.formatNumber(item.stock)} ${item.unit}",
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: isLow
                                  ? Colors.red.withValues(alpha: 0.1)
                                  : Colors.green.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              isLow ? "Stok Rendah" : "Sehat",
                              style: TextStyle(
                                color: isLow ? Colors.red : Colors.green,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 140,
                          child: Row(
                            children: [
                              _actionIcon(
                                Icons.add_circle_outline_rounded,
                                () => controller.updateStock(item, 1),
                                color: POSColors.primary,
                              ),
                              const SizedBox(width: 8),
                              _actionIcon(
                                Icons.remove_circle_outline_rounded,
                                () => controller.updateStock(item, -1),
                                color: POSColors.accentOrange,
                              ),
                              const SizedBox(width: 8),
                              _actionIcon(
                                Icons.delete_outline_rounded,
                                () => controller.removeInventoryItem(item),
                                color: Colors.redAccent,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _tableHeader(String label, {int flex = 1, double? width}) {
    Widget text = Text(
      label.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w900,
        letterSpacing: 1,
        color: POSColors.textSubtle,
      ),
    );
    return width != null
        ? SizedBox(width: width, child: text)
        : Expanded(flex: flex, child: text);
  }

  Widget _actionIcon(IconData icon, VoidCallback onTap, {Color? color}) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          border: Border.all(color: POSColors.border),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 18, color: color ?? POSColors.primary),
      ),
    );
  }
}

class _MoreMenuItem {
  final AdminMenu menu;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  _MoreMenuItem({
    required this.menu,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}
