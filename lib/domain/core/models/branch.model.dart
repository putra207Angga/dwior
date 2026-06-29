import 'package:hive/hive.dart';

part 'branch.model.g.dart';

@HiveType(typeId: 21)
class Branch extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String address;

  @HiveField(3)
  String phone;

  @HiveField(4)
  String? email;

  @HiveField(5)
  String timezone;

  @HiveField(6)
  bool isActive;

  @HiveField(7)
  String? managerId;

  @HiveField(8)
  String? managerName;

  @HiveField(9)
  DateTime openingDate;

  @HiveField(10)
  Map<String, dynamic>? settings;

  Branch({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    this.email,
    this.timezone = 'Asia/Jakarta',
    this.isActive = true,
    this.managerId,
    this.managerName,
    DateTime? openingDate,
    this.settings,
  }) : openingDate = openingDate ?? DateTime.now();
}

@HiveType(typeId: 22)
class StockTransfer extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String fromBranchId;

  @HiveField(2)
  String fromBranchName;

  @HiveField(3)
  String toBranchId;

  @HiveField(4)
  String toBranchName;

  @HiveField(5)
  List<TransferItem> items;

  @HiveField(6)
  TransferStatus status;

  @HiveField(7)
  DateTime requestDate;

  @HiveField(8)
  DateTime? sentDate;

  @HiveField(9)
  DateTime? receivedDate;

  @HiveField(10)
  String requestedBy;

  @HiveField(11)
  String? notes;

  StockTransfer({
    required this.id,
    required this.fromBranchId,
    required this.fromBranchName,
    required this.toBranchId,
    required this.toBranchName,
    required this.items,
    this.status = TransferStatus.pending,
    DateTime? requestDate,
    this.sentDate,
    this.receivedDate,
    required this.requestedBy,
    this.notes,
  }) : requestDate = requestDate ?? DateTime.now();
}

@HiveType(typeId: 23)
class TransferItem extends HiveObject {
  @HiveField(0)
  String productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  double requestedQuantity;

  @HiveField(3)
  double? sentQuantity;

  @HiveField(4)
  double? receivedQuantity;

  @HiveField(5)
  String unit;

  TransferItem({
    required this.productId,
    required this.productName,
    required this.requestedQuantity,
    this.sentQuantity,
    this.receivedQuantity,
    required this.unit,
  });
}

@HiveType(typeId: 24)
enum TransferStatus {
  @HiveField(0)
  pending,

  @HiveField(1)
  approved,

  @HiveField(2)
  sent,

  @HiveField(3)
  received,

  @HiveField(4)
  cancelled,
}

extension TransferStatusExtension on TransferStatus {
  String get displayName {
    switch (this) {
      case TransferStatus.pending:
        return 'Menunggu';
      case TransferStatus.approved:
        return 'Disetujui';
      case TransferStatus.sent:
        return 'Dikirim';
      case TransferStatus.received:
        return 'Diterima';
      case TransferStatus.cancelled:
        return 'Dibatalkan';
    }
  }
}
