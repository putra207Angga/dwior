import 'package:hive/hive.dart';

part 'online_order.model.g.dart';

@HiveType(typeId: 25)
class OnlineOrder extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  OrderSource source;

  @HiveField(2)
  String externalOrderId;

  @HiveField(3)
  String customerName;

  @HiveField(4)
  String customerPhone;

  @HiveField(5)
  List<OnlineOrderItem> items;

  @HiveField(6)
  double totalAmount;

  @HiveField(7)
  OnlineOrderStatus status;

  @HiveField(8)
  DeliveryInfo? delivery;

  @HiveField(9)
  DateTime orderTime;

  @HiveField(10)
  DateTime? acceptedTime;

  @HiveField(11)
  DateTime? readyTime;

  @HiveField(12)
  DateTime? completedTime;

  @HiveField(13)
  String? notes;

  OnlineOrder({
    required this.id,
    required this.source,
    required this.externalOrderId,
    required this.customerName,
    required this.customerPhone,
    required this.items,
    required this.totalAmount,
    this.status = OnlineOrderStatus.pending,
    this.delivery,
    DateTime? orderTime,
    this.acceptedTime,
    this.readyTime,
    this.completedTime,
    this.notes,
  }) : orderTime = orderTime ?? DateTime.now();
}

@HiveType(typeId: 26)
class OnlineOrderItem extends HiveObject {
  @HiveField(0)
  String productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  int quantity;

  @HiveField(3)
  double price;

  @HiveField(4)
  String? notes;

  OnlineOrderItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    this.notes,
  });

  double get total => quantity * price;
}

@HiveType(typeId: 27)
class DeliveryInfo extends HiveObject {
  @HiveField(0)
  String address;

  @HiveField(1)
  String? driverName;

  @HiveField(2)
  String? driverPhone;

  @HiveField(3)
  double? deliveryFee;

  @HiveField(4)
  DateTime? estimatedArrival;

  DeliveryInfo({
    required this.address,
    this.driverName,
    this.driverPhone,
    this.deliveryFee,
    this.estimatedArrival,
  });
}

@HiveType(typeId: 28)
enum OrderSource {
  @HiveField(0)
  gofood,

  @HiveField(1)
  grabfood,

  @HiveField(2)
  shopeefood,

  @HiveField(3)
  website,

  @HiveField(4)
  whatsapp,
}

extension OrderSourceExtension on OrderSource {
  String get displayName {
    switch (this) {
      case OrderSource.gofood:
        return 'GoFood';
      case OrderSource.grabfood:
        return 'GrabFood';
      case OrderSource.shopeefood:
        return 'ShopeeFood';
      case OrderSource.website:
        return 'Website';
      case OrderSource.whatsapp:
        return 'WhatsApp';
    }
  }
}

@HiveType(typeId: 29)
enum OnlineOrderStatus {
  @HiveField(0)
  pending,

  @HiveField(1)
  accepted,

  @HiveField(2)
  preparing,

  @HiveField(3)
  ready,

  @HiveField(4)
  pickedUp,

  @HiveField(5)
  delivered,

  @HiveField(6)
  cancelled,
}

extension OnlineOrderStatusExtension on OnlineOrderStatus {
  String get displayName {
    switch (this) {
      case OnlineOrderStatus.pending:
        return 'Menunggu';
      case OnlineOrderStatus.accepted:
        return 'Diterima';
      case OnlineOrderStatus.preparing:
        return 'Diproses';
      case OnlineOrderStatus.ready:
        return 'Siap';
      case OnlineOrderStatus.pickedUp:
        return 'Diambil';
      case OnlineOrderStatus.delivered:
        return 'Terkirim';
      case OnlineOrderStatus.cancelled:
        return 'Dibatalkan';
    }
  }
}
