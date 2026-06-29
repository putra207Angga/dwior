import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/online_orders/controllers/online_order.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:intl/intl.dart';

class OnlineOrderTrackingScreen extends GetView<OnlineOrderController> {
  const OnlineOrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildStatusFilter(),
          Expanded(child: Obx(() => _buildOrderList())),
        ],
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
            child: const Icon(
              Icons.delivery_dining,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Online Orders',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Obx(
                  () => Text(
                    '${controller.orders.length} pesanan',
                    style: const TextStyle(
                      fontSize: 14,
                      color: POSColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          PressableScale(
            onTap: controller.simulateNewOrder,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: POSColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: POSColors.success),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.add_alert_rounded,
                    color: POSColors.success,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Simulasi Order',
                    style: TextStyle(
                      color: POSColors.success,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusFilter() {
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
              ...OnlineOrderStatus.values.map(
                (status) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _buildFilterChip(status.displayName, status),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, OnlineOrderStatus? status) {
    final isSelected = controller.selectedStatus.value == status;
    return PressableScale(
      onTap: () => controller.filterByStatus(status),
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

  Widget _buildOrderList() {
    final orders = controller.filteredOrders;

    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 80,
              color: POSColors.textSubtle,
            ),
            const SizedBox(height: 16),
            const Text(
              'Belum ada pesanan online',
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
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return _buildOrderCard(order);
      },
    );
  }

  Widget _buildOrderCard(OnlineOrder order) {
    final timeFormatter = DateFormat('HH:mm');
    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _getStatusColor(order.status).withValues(alpha: 0.3),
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
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: _getPlatformColor(
                      order.source,
                    ).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getPlatformIcon(order.source),
                    color: _getPlatformColor(order.source),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.externalOrderId,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      Text(
                        order.source.displayName,
                        style: TextStyle(
                          fontSize: 12,
                          color: _getPlatformColor(order.source),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(order.status).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    order.status.displayName,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: _getStatusColor(order.status),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.person,
                  size: 16,
                  color: POSColors.textSecondary,
                ),
                const SizedBox(width: 8),
                Text(
                  order.customerName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: POSColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(
                  Icons.phone,
                  size: 16,
                  color: POSColors.textSecondary,
                ),
                const SizedBox(width: 8),
                Text(
                  order.customerPhone,
                  style: const TextStyle(
                    fontSize: 14,
                    color: POSColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Items:',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: POSColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            ...order.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: POSColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${item.quantity}x ',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textPrimary,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        item.productName,
                        style: const TextStyle(
                          fontSize: 13,
                          color: POSColors.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      currencyFormatter.format(item.total),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 16,
                  color: POSColors.textSecondary,
                ),
                const SizedBox(width: 8),
                Text(
                  timeFormatter.format(order.orderTime),
                  style: const TextStyle(
                    fontSize: 14,
                    color: POSColors.textSecondary,
                  ),
                ),
                const Spacer(),
                Text(
                  'Total: ${currencyFormatter.format(order.totalAmount)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: POSColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildActionButtons(order),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(OnlineOrder order) {
    switch (order.status) {
      case OnlineOrderStatus.pending:
        return Row(
          children: [
            Expanded(
              child: PressableScale(
                onTap: () => controller.updateOrderStatus(
                  order,
                  OnlineOrderStatus.accepted,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    gradient: POSColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Terima Pesanan',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      case OnlineOrderStatus.accepted:
        return Row(
          children: [
            Expanded(
              child: PressableScale(
                onTap: () => controller.updateOrderStatus(
                  order,
                  OnlineOrderStatus.preparing,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: POSColors.warning,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Mulai Proses',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      case OnlineOrderStatus.preparing:
        return Row(
          children: [
            Expanded(
              child: PressableScale(
                onTap: () => controller.updateOrderStatus(
                  order,
                  OnlineOrderStatus.ready,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: POSColors.success,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Tandai Siap',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      case OnlineOrderStatus.ready:
        return Row(
          children: [
            Expanded(
              child: PressableScale(
                onTap: () => controller.updateOrderStatus(
                  order,
                  OnlineOrderStatus.pickedUp,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: POSColors.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Diambil Driver',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      case OnlineOrderStatus.pickedUp:
        return Row(
          children: [
            Expanded(
              child: PressableScale(
                onTap: () => controller.updateOrderStatus(
                  order,
                  OnlineOrderStatus.delivered,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4CAF50),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Selesai Dikirim',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Color _getStatusColor(OnlineOrderStatus status) {
    switch (status) {
      case OnlineOrderStatus.pending:
        return POSColors.warning;
      case OnlineOrderStatus.accepted:
        return POSColors.primary;
      case OnlineOrderStatus.preparing:
        return const Color(0xFFFF9800);
      case OnlineOrderStatus.ready:
        return POSColors.success;
      case OnlineOrderStatus.pickedUp:
        return const Color(0xFF2196F3);
      case OnlineOrderStatus.delivered:
        return const Color(0xFF4CAF50);
      case OnlineOrderStatus.cancelled:
        return POSColors.error;
    }
  }

  Color _getPlatformColor(OrderSource source) {
    switch (source) {
      case OrderSource.gofood:
        return const Color(0xFF00AA13);
      case OrderSource.grabfood:
        return const Color(0xFF00B14F);
      case OrderSource.shopeefood:
        return const Color(0xFFEE4D2D);
      case OrderSource.website:
        return POSColors.primary;
      case OrderSource.whatsapp:
        return const Color(0xFF25D366);
    }
  }

  IconData _getPlatformIcon(OrderSource source) {
    switch (source) {
      case OrderSource.gofood:
      case OrderSource.grabfood:
      case OrderSource.shopeefood:
        return Icons.delivery_dining;
      case OrderSource.website:
        return Icons.language;
      case OrderSource.whatsapp:
        return Icons.chat;
    }
  }
}
