import 'package:hive/hive.dart';

part 'promo.model.g.dart';

@HiveType(typeId: 5)
enum PromoType {
  @HiveField(0)
  percentage,

  @HiveField(1)
  fixedAmount,

  @HiveField(2)
  buyOneGetOne,

  @HiveField(3)
  bundle,

  @HiveField(4)
  happyHour,
}

extension PromoTypeExtension on PromoType {
  String get displayName {
    switch (this) {
      case PromoType.percentage:
        return 'Diskon Persentase';
      case PromoType.fixedAmount:
        return 'Potongan Harga';
      case PromoType.buyOneGetOne:
        return 'Beli 1 Gratis 1';
      case PromoType.bundle:
        return 'Paket Bundling';
      case PromoType.happyHour:
        return 'Happy Hour';
    }
  }
}

@HiveType(typeId: 6)
class Promo extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String? description;

  @HiveField(3)
  PromoType type;

  @HiveField(4)
  double value; // percentage or fixed amount

  @HiveField(5)
  DateTime startDate;

  @HiveField(6)
  DateTime endDate;

  @HiveField(7)
  List<String>? applicableProducts;

  @HiveField(8)
  List<String>? applicableCategories;

  @HiveField(9)
  double? minimumPurchase;

  @HiveField(10)
  int? maxUsage;

  @HiveField(11)
  int currentUsage;

  @HiveField(12)
  bool isActive;

  @HiveField(13)
  String? promoCode;

  Promo({
    required this.id,
    required this.name,
    this.description,
    required this.type,
    required this.value,
    required this.startDate,
    required this.endDate,
    this.applicableProducts,
    this.applicableCategories,
    this.minimumPurchase,
    this.maxUsage,
    this.currentUsage = 0,
    this.isActive = true,
    this.promoCode,
  });

  bool isValid({double? orderTotal, List<String>? productIds}) {
    // Check if promo is active
    if (!isActive) return false;

    // Check date range
    final now = DateTime.now();
    if (now.isBefore(startDate) || now.isAfter(endDate)) return false;

    // Check usage limit
    if (maxUsage != null && currentUsage >= maxUsage!) return false;

    // Check minimum purchase
    if (minimumPurchase != null && (orderTotal ?? 0) < minimumPurchase!) {
      return false;
    }

    // Check applicable products
    if (applicableProducts != null &&
        applicableProducts!.isNotEmpty &&
        productIds != null) {
      final hasApplicableProduct = productIds.any(
        (id) => applicableProducts!.contains(id),
      );
      if (!hasApplicableProduct) return false;
    }

    return true;
  }

  double calculateDiscount(double subtotal, {List<String>? productIds}) {
    if (!isValid(orderTotal: subtotal, productIds: productIds)) return 0;

    switch (type) {
      case PromoType.percentage:
        return subtotal * (value / 100);
      case PromoType.fixedAmount:
        return value;
      case PromoType.buyOneGetOne:
      case PromoType.bundle:
      case PromoType.happyHour:
        // These require more complex logic based on items
        return 0;
    }
  }

  void incrementUsage() {
    currentUsage++;
  }
}
