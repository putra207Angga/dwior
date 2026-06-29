import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'dart:math';

class OnlineOrderService extends GetxService {
  late Box<OnlineOrder> _orderBox;
  final orders = <OnlineOrder>[].obs;

  Future<OnlineOrderService> init() async {
    _orderBox = await Hive.openBox<OnlineOrder>('online_orders');
    _loadOrders();
    // Listen to box changes
    _orderBox.watch().listen((_) => _loadOrders());
    return this;
  }

  void _loadOrders() {
    orders.assignAll(
      _orderBox.values.toList()
        ..sort((a, b) => b.orderTime.compareTo(a.orderTime)),
    );
  }

  Future<void> saveOrder(OnlineOrder order) async {
    await _orderBox.put(order.id, order);
  }

  Future<void> updateOrderStatus(
    String orderId,
    OnlineOrderStatus status,
  ) async {
    final order = _orderBox.get(orderId);
    if (order != null) {
      order.status = status;
      if (status == OnlineOrderStatus.accepted) {
        order.acceptedTime = DateTime.now();
      } else if (status == OnlineOrderStatus.ready) {
        order.readyTime = DateTime.now();
      } else if (status == OnlineOrderStatus.delivered) {
        order.completedTime = DateTime.now();
      }
      await order.save();
    }
  }

  Future<void> deleteOrder(String orderId) async {
    await _orderBox.delete(orderId);
  }

  // Simulation: Add random incoming order
  Future<void> simulateIncomingOrder() async {
    final random = Random();
    final sources = OrderSource.values;
    final source = sources[random.nextInt(sources.length)];

    final id = 'OO${random.nextInt(1000).toString().padLeft(3, '0')}';
    final externalId =
        '#${source.displayName.substring(0, 2).toUpperCase()}-${random.nextInt(999).toString().padLeft(3, '0')}';

    final names = ['Andi', 'Budi', 'Cici', 'Dedi', 'Euis', 'Fifi'];
    final name = names[random.nextInt(names.length)];

    final order = OnlineOrder(
      id: id,
      source: source,
      externalOrderId: externalId,
      customerName: name,
      customerPhone:
          '0812${random.nextInt(99999999).toString().padLeft(8, '0')}',
      totalAmount: (random.nextInt(10) + 2) * 10000.0,
      items: [
        OnlineOrderItem(
          productId: '1',
          productName: 'Produk Simulasi',
          quantity: random.nextInt(3) + 1,
          price: 15000,
        ),
      ],
      orderTime: DateTime.now(),
      status: OnlineOrderStatus.pending,
    );

    await saveOrder(order);
  }
}
