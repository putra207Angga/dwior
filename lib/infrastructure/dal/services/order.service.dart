import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class OrderService extends GetxService {
  final _orders = <Order>[].obs;
  List<Order> get orders => _orders;

  @override
  void onInit() {
    super.onInit();
    // Pre-populate with a mock order using new status
    _orders.add(
      Order(
        id: "27362",
        customerName: "Budi Santoso",
        items: [
          OrderItem(
            product: Product.mock(
              id: "4",
              name: "Americano",
              price: 22000,
              category: "Kopi",
            ),
            quantity: 2,
          ),
        ],
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        status: OrderStatus.pending,
      ),
    );
  }

  Future<void> placeOrder(Order order) async {
    await Future.delayed(const Duration(milliseconds: 800));
    _orders.add(order);
  }

  Future<void> updateStatus(Order order, OrderStatus status) async {
    final index = _orders.indexOf(order);
    if (index != -1) {
      _orders[index] = order.copyWith(status: status);
    }
  }

  Future<void> removeOrder(Order order) async {
    _orders.remove(order);
  }
}
