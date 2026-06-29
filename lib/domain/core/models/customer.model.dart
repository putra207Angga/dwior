import 'package:hive/hive.dart';

part 'customer.model.g.dart';

@HiveType(typeId: 3)
enum LoyaltyTier {
  @HiveField(0)
  bronze,

  @HiveField(1)
  silver,

  @HiveField(2)
  gold,

  @HiveField(3)
  platinum,
}

extension LoyaltyTierExtension on LoyaltyTier {
  String get displayName {
    switch (this) {
      case LoyaltyTier.bronze:
        return 'Bronze';
      case LoyaltyTier.silver:
        return 'Silver';
      case LoyaltyTier.gold:
        return 'Gold';
      case LoyaltyTier.platinum:
        return 'Platinum';
    }
  }

  int get minPoints {
    switch (this) {
      case LoyaltyTier.bronze:
        return 0;
      case LoyaltyTier.silver:
        return 1000;
      case LoyaltyTier.gold:
        return 5000;
      case LoyaltyTier.platinum:
        return 15000;
    }
  }

  double get discountPercentage {
    switch (this) {
      case LoyaltyTier.bronze:
        return 0;
      case LoyaltyTier.silver:
        return 5;
      case LoyaltyTier.gold:
        return 10;
      case LoyaltyTier.platinum:
        return 15;
    }
  }
}

@HiveType(typeId: 4)
class Customer extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String? phone;

  @HiveField(3)
  String? email;

  @HiveField(4)
  LoyaltyTier tier;

  @HiveField(5)
  int points;

  @HiveField(6)
  final DateTime joinDate;

  @HiveField(7)
  DateTime? birthday;

  @HiveField(8)
  List<String> orderHistory;

  @HiveField(9)
  double totalSpent;

  @HiveField(10)
  DateTime? lastVisitDate;

  @HiveField(11)
  List<String> tags;

  Customer({
    required this.id,
    required this.name,
    this.phone,
    this.email,
    this.tier = LoyaltyTier.bronze,
    this.points = 0,
    required this.joinDate,
    this.birthday,
    List<String>? orderHistory,
    this.totalSpent = 0,
    this.lastVisitDate,
    List<String>? tags,
  }) : orderHistory = orderHistory ?? [],
       tags = tags ?? [];

  int get visitCount => orderHistory.length;

  void addOrder(String orderId, double amount) {
    orderHistory.add(orderId);
    totalSpent += amount;
    lastVisitDate = DateTime.now();

    // Add points (1 point per Rp1000)
    points += (amount / 1000).floor();

    // Update tier based on points
    _updateTier();
  }

  // CRM Analytics Helpers
  int get recencyInDays {
    if (lastVisitDate == null) {
      return DateTime.now().difference(joinDate).inDays.abs();
    }
    return DateTime.now().difference(lastVisitDate!).inDays;
  }

  /// RFM Segment Logic
  String get customerSegment {
    final r = recencyInDays;
    final f = visitCount;
    final m = totalSpent;

    if (r <= 7 && f >= 10 && m > 5000000) return "Champion";
    if (r <= 30 && f >= 5) return "Loyalist";
    if (r > 60) return "At Risk";
    if (r > 120) return "Hibernating";
    return "Regular";
  }

  void _updateTier() {
    if (points >= LoyaltyTier.platinum.minPoints) {
      tier = LoyaltyTier.platinum;
    } else if (points >= LoyaltyTier.gold.minPoints) {
      tier = LoyaltyTier.gold;
    } else if (points >= LoyaltyTier.silver.minPoints) {
      tier = LoyaltyTier.silver;
    } else {
      tier = LoyaltyTier.bronze;
    }
  }

  void redeemPoints(int pointsToRedeem) {
    if (points >= pointsToRedeem) {
      points -= pointsToRedeem;
      _updateTier();
    }
  }
}
