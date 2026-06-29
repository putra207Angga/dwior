import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/kitchen/controllers/kitchen.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pulse_container.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';

class KitchenScreen extends GetView<KitchenController> {
  const KitchenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 900;

        return Scaffold(
          backgroundColor: POSColors.background,
          appBar: isMobile
              ? AppBar(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  leading: Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu, color: POSColors.primary),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  title: Obx(() {
                    switch (controller.currentMenu.value) {
                      case KitchenMenu.dashboard:
                        return const Text(
                          "Dapur",
                          style: TextStyle(
                            color: POSColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      case KitchenMenu.history:
                        return const Text(
                          "Riwayat",
                          style: TextStyle(
                            color: POSColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      case KitchenMenu.settings:
                        return const Text(
                          "Sistem",
                          style: TextStyle(
                            color: POSColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                    }
                  }),
                )
              : null,
          drawer: isMobile ? _buildMobileDrawer() : null,
          body: Row(
            children: [
              // Premium Sidebar (Desktop only)
              if (!isMobile) _buildKitchenSidebar(),

              // Main Dynamic Content
              Expanded(
                child: SafeArea(
                  child: Obx(() {
                    switch (controller.currentMenu.value) {
                      case KitchenMenu.dashboard:
                        return _buildActiveOrdersView(context);
                      case KitchenMenu.history:
                        return _buildHistoryView(context);
                      case KitchenMenu.settings:
                        return _buildSettingsView(context);
                    }
                  }),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActiveOrdersView(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildKitchenHeader(
          context,
          "Pesanan Aktif",
          "${controller.orders.length} AKTIF",
        ),
        Expanded(
          child: Obx(
            () => controller.orders.isEmpty
                ? _buildEmptyState()
                : isMobile
                ? ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 0,
                    ),
                    itemCount: controller.orders.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 20),
                    itemBuilder: (context, index) => _buildOrderCard(
                      controller.orders[index],
                      isMobile: true,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(40, 0, 40, 40),
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.orders.length,
                    itemBuilder: (context, index) => _buildOrderCard(
                      controller.orders[index],
                      isMobile: false,
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryView(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildKitchenHeader(
          context,
          "Riwayat Pesanan",
          "${controller.completedOrders.length} HARI INI",
        ),
        Expanded(
          child: Obx(() {
            if (controller.completedOrders.isEmpty) {
              return _buildEmptyHistoryState();
            }
            return ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
              itemCount: controller.completedOrders.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) =>
                  _buildHistoryItem(controller.completedOrders[index]),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildHistoryItem(KitchenOrder order) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_rounded,
              color: Colors.green,
              size: 24,
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Pesanan #${order.id}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  "${order.items.length} produk • ${order.customerName ?? 'Pelanggan'}",
                  style: const TextStyle(color: POSColors.textSecondary),
                ),
              ],
            ),
          ),
          const Text(
            "Selesai",
            style: TextStyle(fontWeight: FontWeight.w900, color: Colors.green),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsView(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildKitchenHeader(context, "Pengaturan Dapur", "Konfigurasi Sistem"),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
            children: [
              Obx(
                () => _buildSettingTile(
                  "Printer Dapur",
                  controller.isPrinterConnected.value
                      ? "Terhubung (Epson TM-T88)"
                      : "Terputus",
                  Icons.print_rounded,
                  controller.isPrinterConnected.value,
                  (v) => controller.isPrinterConnected.value = v,
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => _buildSettingTile(
                  "Notifikasi Pesanan",
                  controller.isNotificationsEnabled.value
                      ? "Suara & Visual Aktif"
                      : "Nonaktif",
                  Icons.notifications_active_rounded,
                  controller.isNotificationsEnabled.value,
                  (v) => controller.isNotificationsEnabled.value = v,
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => _buildSettingTile(
                  "Penyegaran Otomatis",
                  controller.isAutoRefreshEnabled.value
                      ? "Update setiap 5 detik"
                      : "Manual",
                  Icons.sync_rounded,
                  controller.isAutoRefreshEnabled.value,
                  (v) => controller.isAutoRefreshEnabled.value = v,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingTile(
    String title,
    String subtitle,
    IconData icon,
    bool status,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        children: [
          Icon(icon, color: POSColors.primary, size: 28),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: POSColors.textSecondary),
                ),
              ],
            ),
          ),
          Switch(
            value: status,
            onChanged: (v) {
              onChanged(v);
              HapticFeedback.lightImpact();
            },
            activeThumbColor: POSColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildKitchenSidebar() {
    return Container(
      width: 120,
      decoration: const BoxDecoration(
        color: POSColors.primary,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.restaurant_menu_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 80),
                    _sidebarIcon(
                      KitchenMenu.dashboard,
                      Icons.grid_view_rounded,
                      "Dapur",
                    ),
                    _sidebarIcon(
                      KitchenMenu.history,
                      Icons.history_rounded,
                      "Riwayat",
                    ),
                    _sidebarIcon(
                      KitchenMenu.settings,
                      Icons.tune_rounded,
                      "Sistem",
                    ),
                    const Spacer(),
                    _sidebarActionIcon(
                      Icons.power_settings_new_rounded,
                      () => Get.offAllNamed('/login'),
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _sidebarIcon(KitchenMenu menu, IconData icon, String label) {
    return Obx(() {
      bool isActive = controller.currentMenu.value == menu;
      return PressableScale(
        onTap: () => controller.changeMenu(menu),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 80,
          margin: const EdgeInsets.only(bottom: 32),
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: Colors.white.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : [],
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isActive
                    ? POSColors.primary
                    : Colors.white.withValues(alpha: 0.5),
                size: 28,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: isActive
                      ? POSColors.primary
                      : Colors.white.withValues(alpha: 0.5),
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _sidebarActionIcon(IconData icon, VoidCallback onTap) {
    return PressableScale(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white.withValues(alpha: 0.7)),
      ),
    );
  }

  Widget _buildKitchenHeader(BuildContext context, String title, String badge) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    if (isMobile) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                _buildCompactTimeLabel(),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              "LIVE MONITORING SYSTEM · $badge",
              style: TextStyle(
                color: POSColors.textSecondary,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(40, 60, 40, 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  color: POSColors.textPrimary,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "LIVE MONITORING SYSTEM · $badge",
                    style: TextStyle(
                      color: POSColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: _buildTimeLabel(),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeLabel() {
    return StreamBuilder<DateTime>(
      stream: Stream.periodic(
        const Duration(seconds: 1),
        (_) => DateTime.now(),
      ),
      builder: (context, snapshot) {
        final time = snapshot.data ?? DateTime.now();
        return Row(
          children: [
            const Icon(
              Icons.access_time_filled_rounded,
              color: POSColors.primary,
              size: 24,
            ),
            const SizedBox(width: 16),
            Text(
              "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:${time.second.toString().padLeft(2, '0')}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: POSColors.textPrimary,
                fontFamily: 'Courier',
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCompactTimeLabel() {
    return StreamBuilder<DateTime>(
      stream: Stream.periodic(
        const Duration(seconds: 1),
        (_) => DateTime.now(),
      ),
      builder: (context, snapshot) {
        final time = snapshot.data ?? DateTime.now();
        return Text(
          "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}",
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w900,
            color: POSColors.primary,
            fontFamily: 'Courier',
          ),
        );
      },
    );
  }

  Widget _buildMobileDrawer() {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(gradient: POSColors.primaryGradient),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.restaurant_menu_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Pusat Dapur",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Monitoring System",
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _buildDrawerItem(
              KitchenMenu.dashboard,
              Icons.grid_view_rounded,
              "Dashboard Dapur",
            ),
            _buildDrawerItem(
              KitchenMenu.history,
              Icons.history_rounded,
              "Riwayat Pesanan",
            ),
            _buildDrawerItem(
              KitchenMenu.settings,
              Icons.tune_rounded,
              "Pengaturan",
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(
                Icons.power_settings_new_rounded,
                color: Colors.red,
              ),
              title: const Text(
                "Logout",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () => Get.offAllNamed('/login'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(KitchenMenu menu, IconData icon, String label) {
    return Obx(() {
      final isActive = controller.currentMenu.value == menu;
      return ListTile(
        leading: Icon(
          icon,
          color: isActive ? POSColors.primary : POSColors.textSecondary,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? POSColors.primary : POSColors.textPrimary,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        selected: isActive,
        onTap: () {
          controller.changeMenu(menu);
          Get.back();
        },
      );
    });
  }

  Widget _buildOrderCard(KitchenOrder order, {bool isMobile = false}) {
    bool isUrgent = order.status == KitchenOrderStatus.newOrder;
    final waitTime = DateTime.now().difference(order.createdAt).inMinutes;
    final isOverWait = waitTime > 15;

    return PulseContainer(
      color: POSColors.accentOrange,
      pulse: isUrgent || isOverWait,
      child: Container(
        width: isMobile ? double.infinity : 380,
        margin: EdgeInsets.only(right: isMobile ? 0 : 40),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(isMobile ? 24 : 40),
          boxShadow: [
            BoxShadow(
              color: isUrgent
                  ? POSColors.accentOrange.withValues(alpha: 0.1)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(isMobile ? 20 : 32),
              decoration: BoxDecoration(
                gradient: isUrgent
                    ? POSColors.accentGradient
                    : (order.status == KitchenOrderStatus.ready
                          ? const LinearGradient(
                              colors: [Colors.green, Color(0xFF4CAF50)],
                            )
                          : LinearGradient(
                              colors: [
                                POSColors.primary.withValues(alpha: 0.1),
                                POSColors.primary.withValues(alpha: 0.05),
                              ],
                            )),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatusBadge(order.status),
                      Text(
                        "${waitTime}m yang lalu",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color:
                              isUrgent ||
                                  order.status == KitchenOrderStatus.ready
                              ? Colors.white.withValues(alpha: 0.8)
                              : POSColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: isMobile ? 12 : 24),
                  Row(
                    children: [
                      Container(
                        width: isMobile ? 36 : 48,
                        height: isMobile ? 36 : 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          order.tableNumber?.replaceAll('M-', '') ?? "??",
                          style: TextStyle(
                            fontSize: isMobile ? 14 : 18,
                            fontWeight: FontWeight.w900,
                            color:
                                isUrgent ||
                                    order.status == KitchenOrderStatus.ready
                                ? Colors.white
                                : POSColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.customerName?.toUpperCase() ?? "PELANGGAN",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: isMobile ? 16 : 20,
                                fontWeight: FontWeight.w900,
                                color:
                                    isUrgent ||
                                        order.status == KitchenOrderStatus.ready
                                    ? Colors.white
                                    : POSColors.textPrimary,
                                letterSpacing: -0.5,
                              ),
                            ),
                            Text(
                              "ORD #${order.orderNumber}",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                color:
                                    isUrgent ||
                                        order.status == KitchenOrderStatus.ready
                                    ? Colors.white.withValues(alpha: 0.6)
                                    : POSColors.textSubtle,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: isMobile ? 200 : null, // Fix height on mobile list
              child: ListView.separated(
                padding: EdgeInsets.all(isMobile ? 20 : 32),
                shrinkWrap: !isMobile,
                physics: isMobile
                    ? const ClampingScrollPhysics()
                    : const NeverScrollableScrollPhysics(),
                itemCount: order.items.length,
                separatorBuilder: (context, index) =>
                    SizedBox(height: isMobile ? 12 : 24),
                itemBuilder: (context, index) {
                  final item = order.items[index];
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: POSColors.primary.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: POSColors.primary.withValues(alpha: 0.1),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "${item.quantity}",
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            color: POSColors.primary,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.productName,
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: isMobile ? 14 : 18,
                                color: POSColors.textPrimary,
                              ),
                            ),
                            if (item.notes != null) ...[
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: POSColors.error.withValues(
                                    alpha: 0.05,
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  item.notes!,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: POSColors.error,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            if (!isMobile)
              const Expanded(child: SizedBox()), // Fill space on desktop
            Padding(
              padding: EdgeInsets.all(isMobile ? 20 : 32),
              child: PressableScale(
                onTap: () {
                  if (order.status == KitchenOrderStatus.newOrder) {
                    controller.updateOrderStatus(
                      order,
                      KitchenOrderStatus.preparing,
                    );
                  } else if (order.status == KitchenOrderStatus.preparing) {
                    controller.updateOrderStatus(
                      order,
                      KitchenOrderStatus.ready,
                    );
                  } else if (order.status == KitchenOrderStatus.ready) {
                    controller.updateOrderStatus(
                      order,
                      KitchenOrderStatus.served,
                    );
                  }
                },
                child: Container(
                  width: double.infinity,
                  height: isMobile ? 60 : 72,
                  decoration: BoxDecoration(
                    gradient: order.status == KitchenOrderStatus.ready
                        ? const LinearGradient(
                            colors: [Colors.green, Color(0xFF43A047)],
                          )
                        : (isUrgent
                              ? POSColors.accentGradient
                              : POSColors.primaryGradient),
                    borderRadius: BorderRadius.circular(isMobile ? 16 : 24),
                    boxShadow: [
                      BoxShadow(
                        color:
                            (isUrgent
                                    ? POSColors.accentOrange
                                    : (order.status == KitchenOrderStatus.ready
                                          ? Colors.green
                                          : POSColors.primary))
                                .withValues(alpha: 0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    order.status == KitchenOrderStatus.newOrder
                        ? (isMobile ? "PROSES" : "PROSES SEKARANG")
                        : (order.status == KitchenOrderStatus.preparing
                              ? (isMobile ? "SIAP SAJI" : "TANDAI SIAP SAJI")
                              : (isMobile ? "SELESAI" : "PESANAN SELESAI")),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                      fontSize: isMobile ? 12 : 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(KitchenOrderStatus status) {
    Color color;
    String label;
    bool whiteText = false;
    switch (status) {
      case KitchenOrderStatus.newOrder:
        color = Colors.white.withValues(alpha: 0.2);
        label = "PENDING";
        whiteText = true;
        break;
      case KitchenOrderStatus.preparing:
        color = POSColors.accentBlue;
        label = "DIPROSES";
        break;
      case KitchenOrderStatus.ready:
        color = Colors.white.withValues(alpha: 0.2);
        label = "SIAP SAJI";
        whiteText = true;
        break;
      default:
        color = POSColors.textSubtle.withValues(alpha: 0.1);
        label = status.name.toUpperCase();
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: whiteText
            ? Colors.white.withValues(alpha: 0.2)
            : color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: whiteText
              ? Colors.white.withValues(alpha: 0.3)
              : color.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (status == KitchenOrderStatus.preparing)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: SizedBox(
                width: 10,
                height: 10,
                child: CircularProgressIndicator(strokeWidth: 2, color: color),
              ),
            ),
          Text(
            label,
            style: TextStyle(
              color: whiteText ? Colors.white : color,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.restaurant_rounded,
            size: 80,
            color: POSColors.textSubtle.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 24),
          const Text(
            "Tidak ada pesanan aktif saat ini",
            style: TextStyle(color: POSColors.textSecondary, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyHistoryState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history_rounded,
            size: 80,
            color: POSColors.textSubtle.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 24),
          const Text(
            "Belum ada pesanan yang selesai hari ini",
            style: TextStyle(color: POSColors.textSecondary, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
