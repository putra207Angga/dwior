import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/dal/services/online_order.service.dart';

class OnlineOrderController extends GetxController {
  final _service = Get.find<OnlineOrderService>();

  final orders = <OnlineOrder>[].obs;
  final selectedStatus = Rxn<OnlineOrderStatus>();

  @override
  void onInit() {
    super.onInit();
    // Bind orders from service
    orders.bindStream(_service.orders.stream);
    // Force initial load
    orders.assignAll(_service.orders);
  }

  List<OnlineOrder> get filteredOrders {
    if (selectedStatus.value == null) {
      return orders;
    }
    return orders.where((o) => o.status == selectedStatus.value).toList();
  }

  Map<OnlineOrderStatus, int> get orderCountByStatus {
    final result = <OnlineOrderStatus, int>{};
    for (var status in OnlineOrderStatus.values) {
      result[status] = orders.where((o) => o.status == status).length;
    }
    return result;
  }

  void filterByStatus(OnlineOrderStatus? status) {
    selectedStatus.value = status;
    HapticFeedback.lightImpact();
  }

  void updateOrderStatus(OnlineOrder order, OnlineOrderStatus newStatus) {
    _service.updateOrderStatus(order.id, newStatus);
    HapticFeedback.mediumImpact();
    Get.snackbar(
      'Berhasil!',
      'Status order berhasil diupdate',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void simulateNewOrder() {
    _service.simulateIncomingOrder();
  }
}
