import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';

enum KitchenMenu { dashboard, history, settings }

class KitchenController extends GetxController {
  final currentMenu = KitchenMenu.dashboard.obs;
  final orders = <KitchenOrder>[].obs;
  final selectedFilter = KitchenOrderStatus.newOrder.obs;

  // Settings State
  final isPrinterConnected = true.obs;
  final isNotificationsEnabled = true.obs;
  final isAutoRefreshEnabled = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadOrders();
    _startTimer();
  }

  void _loadOrders() {
    // Mock data - in production, load from Hive or listen to order stream
    orders.value = [
      KitchenOrder(
        id: '1',
        orderNumber: 'ORD001',
        items: [
          KitchenOrderItem(
            productId: '1',
            productName: 'Nasi Goreng Spesial',
            quantity: 2,
            notes: 'Pedas level 3',
          ),
          KitchenOrderItem(
            productId: '2',
            productName: 'Es Teh Manis',
            quantity: 2,
          ),
        ],
        status: KitchenOrderStatus.newOrder,
        createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
        tableNumber: 'M-12',
        customerName: 'Budi Santoso',
        priority: 1,
      ),
      KitchenOrder(
        id: '2',
        orderNumber: 'ORD002',
        items: [
          KitchenOrderItem(
            productId: '3',
            productName: 'Ayam Bakar',
            quantity: 1,
          ),
          KitchenOrderItem(
            productId: '4',
            productName: 'Sayur Asem',
            quantity: 1,
          ),
        ],
        status: KitchenOrderStatus.preparing,
        createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
        startedAt: DateTime.now().subtract(const Duration(minutes: 8)),
        tableNumber: 'M-05',
        priority: 2,
      ),
      KitchenOrder(
        id: '3',
        orderNumber: 'ORD003',
        items: [
          KitchenOrderItem(
            productId: '5',
            productName: 'Mie Goreng',
            quantity: 3,
            notes: 'Tanpa sayuran',
          ),
        ],
        status: KitchenOrderStatus.ready,
        createdAt: DateTime.now().subtract(const Duration(minutes: 20)),
        startedAt: DateTime.now().subtract(const Duration(minutes: 18)),
        completedAt: DateTime.now().subtract(const Duration(minutes: 2)),
        tableNumber: 'M-08',
        priority: 2,
      ),
    ];
  }

  void _startTimer() {
    // Update every second to refresh timers
    Future.delayed(const Duration(seconds: 1), () {
      if (!isClosed) {
        orders.refresh();
        _startTimer();
      }
    });
  }

  List<KitchenOrder> get filteredOrders {
    return orders
        .where((order) => order.status == selectedFilter.value)
        .toList()
      ..sort((a, b) {
        // Sort by priority first, then by creation time
        if (a.priority != b.priority) {
          return a.priority.compareTo(b.priority);
        }
        return a.createdAt.compareTo(b.createdAt);
      });
  }

  List<KitchenOrder> get completedOrders {
    return orders
        .where((order) => order.status == KitchenOrderStatus.served)
        .toList()
      ..sort((a, b) => b.completedAt!.compareTo(a.completedAt!));
  }

  int getOrderCount(KitchenOrderStatus status) {
    return orders.where((order) => order.status == status).length;
  }

  void updateOrderStatus(KitchenOrder order, KitchenOrderStatus newStatus) {
    final index = orders.indexWhere((o) => o.id == order.id);
    if (index != -1) {
      order.status = newStatus;

      if (newStatus == KitchenOrderStatus.preparing &&
          order.startedAt == null) {
        order.startedAt = DateTime.now();
      } else if (newStatus == KitchenOrderStatus.ready &&
          order.completedAt == null) {
        order.completedAt = DateTime.now();
      }

      orders[index] = order;
      orders.refresh();
      HapticFeedback.mediumImpact();
    }
  }

  void setFilter(KitchenOrderStatus status) {
    selectedFilter.value = status;
    HapticFeedback.lightImpact();
  }

  void changeMenu(KitchenMenu menu) {
    currentMenu.value = menu;
    HapticFeedback.mediumImpact();
  }
}
