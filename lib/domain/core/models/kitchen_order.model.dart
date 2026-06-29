import 'package:hive/hive.dart';

part 'kitchen_order.model.g.dart';

@HiveType(typeId: 20)
enum KitchenOrderStatus {
  @HiveField(0)
  newOrder,

  @HiveField(1)
  preparing,

  @HiveField(2)
  ready,

  @HiveField(3)
  served,
}

extension KitchenOrderStatusExtension on KitchenOrderStatus {
  String get displayName {
    switch (this) {
      case KitchenOrderStatus.newOrder:
        return 'Pesanan Baru';
      case KitchenOrderStatus.preparing:
        return 'Sedang Dimasak';
      case KitchenOrderStatus.ready:
        return 'Siap Disajikan';
      case KitchenOrderStatus.served:
        return 'Sudah Disajikan';
    }
  }
}

@HiveType(typeId: 21)
class KitchenOrderItem extends HiveObject {
  @HiveField(0)
  final String productId;

  @HiveField(1)
  final String productName;

  @HiveField(2)
  final int quantity;

  @HiveField(3)
  final String? notes;

  KitchenOrderItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    this.notes,
  });
}

@HiveType(typeId: 22)
class KitchenOrder extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String orderNumber;

  @HiveField(2)
  final List<KitchenOrderItem> items;

  @HiveField(3)
  KitchenOrderStatus status;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  DateTime? startedAt;

  @HiveField(6)
  DateTime? completedAt;

  @HiveField(7)
  final String? tableNumber;

  @HiveField(8)
  final String? customerName;

  @HiveField(9)
  final int priority; // 1 = high, 2 = normal, 3 = low

  KitchenOrder({
    required this.id,
    required this.orderNumber,
    required this.items,
    this.status = KitchenOrderStatus.newOrder,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
    this.tableNumber,
    this.customerName,
    this.priority = 2,
  });

  // Calculate elapsed time since order created
  Duration get elapsedTime {
    return DateTime.now().difference(createdAt);
  }

  // Calculate preparation time
  Duration? get preparationTime {
    if (startedAt == null) return null;
    final endTime = completedAt ?? DateTime.now();
    return endTime.difference(startedAt!);
  }

  // Check if order is overdue (>15 minutes)
  bool get isOverdue {
    return elapsedTime.inMinutes > 15 && status != KitchenOrderStatus.served;
  }

  // Format elapsed time as MM:SS
  String get formattedElapsedTime {
    final minutes = elapsedTime.inMinutes;
    final seconds = elapsedTime.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
