import 'product.model.dart';

enum OrderStatus { pending, preparing, ready, completed, cancelled }

class OrderItem {
  final Product product;
  final int quantity;

  OrderItem({required this.product, required this.quantity});

  double get subtotal => product.price * quantity;
}

class Order {
  final String id;
  final List<OrderItem> items;
  final DateTime timestamp;
  final OrderStatus status;
  final String? customerName;

  Order({
    required this.id,
    required this.items,
    required this.timestamp,
    required this.status,
    this.customerName,
  });

  Order copyWith({
    String? id,
    List<OrderItem>? items,
    DateTime? timestamp,
    OrderStatus? status,
    String? customerName,
  }) {
    return Order(
      id: id ?? this.id,
      items: items ?? this.items,
      timestamp: timestamp ?? this.timestamp,
      status: status ?? this.status,
      customerName: customerName ?? this.customerName,
    );
  }

  double get totalAmount => items.fold(0, (sum, item) => sum + item.subtotal);
}
