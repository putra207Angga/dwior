import 'package:hive/hive.dart';

part 'reservation.model.g.dart';

@HiveType(typeId: 9)
class Reservation extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String customerName;

  @HiveField(2)
  String phone;

  @HiveField(3)
  String? email;

  @HiveField(4)
  DateTime reservationTime;

  @HiveField(5)
  int partySize;

  @HiveField(6)
  String? tableId;

  @HiveField(7)
  ReservationStatus status;

  @HiveField(8)
  String? notes;

  @HiveField(9)
  DateTime createdAt;

  @HiveField(10)
  String? customerId;

  Reservation({
    required this.id,
    required this.customerName,
    required this.phone,
    this.email,
    required this.reservationTime,
    required this.partySize,
    this.tableId,
    this.status = ReservationStatus.pending,
    this.notes,
    DateTime? createdAt,
    this.customerId,
  }) : createdAt = createdAt ?? DateTime.now();

  Reservation copyWith({
    String? customerName,
    String? phone,
    String? email,
    DateTime? reservationTime,
    int? partySize,
    String? tableId,
    ReservationStatus? status,
    String? notes,
    String? customerId,
  }) {
    return Reservation(
      id: id,
      customerName: customerName ?? this.customerName,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      reservationTime: reservationTime ?? this.reservationTime,
      partySize: partySize ?? this.partySize,
      tableId: tableId ?? this.tableId,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt,
      customerId: customerId ?? this.customerId,
    );
  }

  bool get isUpcoming {
    return status == ReservationStatus.confirmed &&
        reservationTime.isAfter(DateTime.now());
  }

  bool get isToday {
    final now = DateTime.now();
    return reservationTime.year == now.year &&
        reservationTime.month == now.month &&
        reservationTime.day == now.day;
  }
}

@HiveType(typeId: 10)
enum ReservationStatus {
  @HiveField(0)
  pending,

  @HiveField(1)
  confirmed,

  @HiveField(2)
  seated,

  @HiveField(3)
  completed,

  @HiveField(4)
  cancelled,

  @HiveField(5)
  noShow,
}

extension ReservationStatusExtension on ReservationStatus {
  String get displayName {
    switch (this) {
      case ReservationStatus.pending:
        return 'Menunggu';
      case ReservationStatus.confirmed:
        return 'Dikonfirmasi';
      case ReservationStatus.seated:
        return 'Sudah Duduk';
      case ReservationStatus.completed:
        return 'Selesai';
      case ReservationStatus.cancelled:
        return 'Dibatalkan';
      case ReservationStatus.noShow:
        return 'Tidak Datang';
    }
  }
}
