import 'package:hive/hive.dart';

part 'inventory_alert.model.g.dart';

@HiveType(typeId: 25)
enum AlertSeverity {
  @HiveField(0)
  low,

  @HiveField(1)
  medium,

  @HiveField(2)
  high,

  @HiveField(3)
  critical,
}

@HiveType(typeId: 26)
class InventoryAlert extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String productId;

  @HiveField(2)
  final String productName;

  @HiveField(3)
  final double currentStock;

  @HiveField(4)
  final double minimumStock;

  @HiveField(5)
  final String unit;

  @HiveField(6)
  final AlertSeverity severity;

  @HiveField(7)
  final DateTime createdAt;

  @HiveField(8)
  bool isResolved;

  @HiveField(9)
  DateTime? resolvedAt;

  InventoryAlert({
    required this.id,
    required this.productId,
    required this.productName,
    required this.currentStock,
    required this.minimumStock,
    required this.unit,
    required this.severity,
    required this.createdAt,
    this.isResolved = false,
    this.resolvedAt,
  });

  double get stockPercentage {
    if (minimumStock == 0) return 100;
    return (currentStock / minimumStock) * 100;
  }

  String get severityText {
    switch (severity) {
      case AlertSeverity.low:
        return 'Rendah';
      case AlertSeverity.medium:
        return 'Sedang';
      case AlertSeverity.high:
        return 'Tinggi';
      case AlertSeverity.critical:
        return 'Kritis';
    }
  }
}
