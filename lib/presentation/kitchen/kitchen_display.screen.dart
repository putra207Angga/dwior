import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/kitchen/controllers/kitchen.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';

class KitchenDisplayScreen extends GetView<KitchenController> {
  const KitchenDisplayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildStatusTabs(),
          Expanded(child: Obx(() => _buildOrderGrid())),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: POSColors.primaryGradient,
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.restaurant_menu,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(width: 20),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kitchen Display System',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Dapur - Real-time Order Management',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
              ],
            ),
          ),
          Obx(
            () => _buildStatCard(
              'Pesanan Baru',
              controller.getOrderCount(KitchenOrderStatus.newOrder).toString(),
              POSColors.error,
            ),
          ),
          const SizedBox(width: 16),
          Obx(
            () => _buildStatCard(
              'Sedang Dimasak',
              controller.getOrderCount(KitchenOrderStatus.preparing).toString(),
              POSColors.warning,
            ),
          ),
          const SizedBox(width: 16),
          Obx(
            () => _buildStatCard(
              'Siap Disajikan',
              controller.getOrderCount(KitchenOrderStatus.ready).toString(),
              POSColors.success,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 32,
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
    );
  }

  Widget _buildStatusTabs() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          _buildTabButton(
            'Pesanan Baru',
            KitchenOrderStatus.newOrder,
            POSColors.error,
            Icons.fiber_new_rounded,
          ),
          const SizedBox(width: 16),
          _buildTabButton(
            'Sedang Dimasak',
            KitchenOrderStatus.preparing,
            POSColors.warning,
            Icons.restaurant,
          ),
          const SizedBox(width: 16),
          _buildTabButton(
            'Siap Disajikan',
            KitchenOrderStatus.ready,
            POSColors.success,
            Icons.check_circle,
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(
    String label,
    KitchenOrderStatus status,
    Color color,
    IconData icon,
  ) {
    return Obx(() {
      final isSelected = controller.selectedFilter.value == status;
      return PressableScale(
        onTap: () => controller.setFilter(status),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? color : POSColors.border,
              width: 2,
            ),
            boxShadow: isSelected ? POSColors.softShadow : [],
          ),
          child: Row(
            children: [
              Icon(icon, color: isSelected ? Colors.white : color, size: 24),
              const SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : POSColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildOrderGrid() {
    final orders = controller.filteredOrders;

    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 80, color: POSColors.textSubtle),
            const SizedBox(height: 16),
            Text(
              'Tidak ada pesanan',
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

    return GridView.builder(
      padding: const EdgeInsets.all(24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        childAspectRatio: 0.8,
      ),
      itemCount: orders.length,
      itemBuilder: (context, index) => _buildOrderCard(orders[index]),
    );
  }

  Widget _buildOrderCard(KitchenOrder order) {
    Color statusColor;
    IconData statusIcon;
    String nextStatusLabel;
    KitchenOrderStatus? nextStatus;

    switch (order.status) {
      case KitchenOrderStatus.newOrder:
        statusColor = POSColors.error;
        statusIcon = Icons.fiber_new_rounded;
        nextStatusLabel = 'MULAI MASAK';
        nextStatus = KitchenOrderStatus.preparing;
        break;
      case KitchenOrderStatus.preparing:
        statusColor = POSColors.warning;
        statusIcon = Icons.restaurant;
        nextStatusLabel = 'TANDAI SIAP';
        nextStatus = KitchenOrderStatus.ready;
        break;
      case KitchenOrderStatus.ready:
        statusColor = POSColors.success;
        statusIcon = Icons.check_circle;
        nextStatusLabel = 'SUDAH DISAJIKAN';
        nextStatus = KitchenOrderStatus.served;
        break;
      case KitchenOrderStatus.served:
        statusColor = POSColors.textSubtle;
        statusIcon = Icons.done_all;
        nextStatusLabel = 'SELESAI';
        nextStatus = null;
        break;
    }

    return PressableScale(
      onTap: () {
        if (nextStatus != null) {
          controller.updateOrderStatus(order, nextStatus);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: order.isOverdue ? POSColors.error : statusColor,
            width: 3,
          ),
          boxShadow: POSColors.softShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(21),
                  topRight: Radius.circular(21),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(statusIcon, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.orderNumber,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: POSColors.textPrimary,
                          ),
                        ),
                        if (order.tableNumber != null)
                          Text(
                            'Meja ${order.tableNumber}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: POSColors.textSecondary,
                            ),
                          ),
                      ],
                    ),
                  ),
                  // Timer
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: order.isOverdue ? POSColors.error : statusColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.timer, color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          order.formattedElapsedTime,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Items
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: order.items.length,
                itemBuilder: (context, index) {
                  final item = order.items[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            '${item.quantity}x',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: statusColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.productName,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: POSColors.textPrimary,
                                ),
                              ),
                              if (item.notes != null)
                                Text(
                                  item.notes!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: POSColors.textSecondary,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Action Button
            if (nextStatus != null)
              Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [statusColor, statusColor.withValues(alpha: 0.8)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    nextStatusLabel,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
