import 'package:hive/hive.dart';

part 'supplier.model.g.dart';

@HiveType(typeId: 13)
class Supplier extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String contactPerson;

  @HiveField(3)
  String phone;

  @HiveField(4)
  String? email;

  @HiveField(5)
  String? address;

  @HiveField(6)
  List<String> productCategories;

  @HiveField(7)
  double averageLeadTime; // in days

  @HiveField(8)
  double qualityRating; // 1-5 stars

  @HiveField(9)
  double totalPurchases;

  @HiveField(10)
  int orderCount;

  @HiveField(11)
  bool isActive;

  @HiveField(12)
  DateTime createdAt;

  Supplier({
    required this.id,
    required this.name,
    required this.contactPerson,
    required this.phone,
    this.email,
    this.address,
    this.productCategories = const [],
    this.averageLeadTime = 3,
    this.qualityRating = 5,
    this.totalPurchases = 0,
    this.orderCount = 0,
    this.isActive = true,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  double get averageOrderValue {
    return orderCount > 0 ? totalPurchases / orderCount : 0;
  }

  void recordPurchase(double amount) {
    totalPurchases += amount;
    orderCount++;
  }
}

@HiveType(typeId: 14)
class PurchaseOrder extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String supplierId;

  @HiveField(2)
  String supplierName;

  @HiveField(3)
  List<POItem> items;

  @HiveField(4)
  POStatus status;

  @HiveField(5)
  DateTime orderDate;

  @HiveField(6)
  DateTime? expectedDeliveryDate;

  @HiveField(7)
  DateTime? actualDeliveryDate;

  @HiveField(8)
  double totalAmount;

  @HiveField(9)
  String? notes;

  @HiveField(10)
  String createdBy;

  PurchaseOrder({
    required this.id,
    required this.supplierId,
    required this.supplierName,
    required this.items,
    this.status = POStatus.draft,
    DateTime? orderDate,
    this.expectedDeliveryDate,
    this.actualDeliveryDate,
    required this.totalAmount,
    this.notes,
    required this.createdBy,
  }) : orderDate = orderDate ?? DateTime.now();

  bool get isOverdue {
    if (expectedDeliveryDate == null || status == POStatus.received) {
      return false;
    }
    return DateTime.now().isAfter(expectedDeliveryDate!);
  }
}

@HiveType(typeId: 15)
class POItem extends HiveObject {
  @HiveField(0)
  String productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  double quantity;

  @HiveField(3)
  String unit;

  @HiveField(4)
  double unitPrice;

  @HiveField(5)
  double? receivedQuantity;

  POItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unit,
    required this.unitPrice,
    this.receivedQuantity,
  });

  double get totalPrice => quantity * unitPrice;

  bool get isFullyReceived {
    return receivedQuantity != null && receivedQuantity! >= quantity;
  }
}

@HiveType(typeId: 16)
enum POStatus {
  @HiveField(0)
  draft,

  @HiveField(1)
  sent,

  @HiveField(2)
  confirmed,

  @HiveField(3)
  partiallyReceived,

  @HiveField(4)
  received,

  @HiveField(5)
  cancelled,
}

extension POStatusExtension on POStatus {
  String get displayName {
    switch (this) {
      case POStatus.draft:
        return 'Draft';
      case POStatus.sent:
        return 'Dikirim';
      case POStatus.confirmed:
        return 'Dikonfirmasi';
      case POStatus.partiallyReceived:
        return 'Diterima Sebagian';
      case POStatus.received:
        return 'Diterima';
      case POStatus.cancelled:
        return 'Dibatalkan';
    }
  }
}
