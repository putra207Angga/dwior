import 'package:hive/hive.dart';

part 'waste.model.g.dart';

@HiveType(typeId: 23)
enum WasteType {
  @HiveField(0)
  spoilage,

  @HiveField(1)
  damage,

  @HiveField(2)
  expiration,

  @HiveField(3)
  overproduction,

  @HiveField(4)
  other,
}

extension WasteTypeExtension on WasteType {
  String get displayName {
    switch (this) {
      case WasteType.spoilage:
        return 'Pembusukan';
      case WasteType.damage:
        return 'Kerusakan';
      case WasteType.expiration:
        return 'Kadaluarsa';
      case WasteType.overproduction:
        return 'Produksi Berlebih';
      case WasteType.other:
        return 'Lainnya';
    }
  }
}

@HiveType(typeId: 24)
class Waste extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String productId;

  @HiveField(2)
  final String productName;

  @HiveField(3)
  final double quantity;

  @HiveField(4)
  final String unit;

  @HiveField(5)
  final WasteType type;

  @HiveField(6)
  final double estimatedCost;

  @HiveField(7)
  final DateTime recordedAt;

  @HiveField(8)
  final String? notes;

  @HiveField(9)
  final String recordedBy;

  Waste({
    required this.id,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unit,
    required this.type,
    required this.estimatedCost,
    required this.recordedAt,
    this.notes,
    required this.recordedBy,
  });
}
