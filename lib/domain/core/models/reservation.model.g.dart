// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ReservationAdapter extends TypeAdapter<Reservation> {
  @override
  final int typeId = 9;

  @override
  Reservation read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Reservation(
      id: fields[0] as String,
      customerName: fields[1] as String,
      phone: fields[2] as String,
      email: fields[3] as String?,
      reservationTime: fields[4] as DateTime,
      partySize: fields[5] as int,
      tableId: fields[6] as String?,
      status: fields[7] as ReservationStatus,
      notes: fields[8] as String?,
      createdAt: fields[9] as DateTime?,
      customerId: fields[10] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Reservation obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.customerName)
      ..writeByte(2)
      ..write(obj.phone)
      ..writeByte(3)
      ..write(obj.email)
      ..writeByte(4)
      ..write(obj.reservationTime)
      ..writeByte(5)
      ..write(obj.partySize)
      ..writeByte(6)
      ..write(obj.tableId)
      ..writeByte(7)
      ..write(obj.status)
      ..writeByte(8)
      ..write(obj.notes)
      ..writeByte(9)
      ..write(obj.createdAt)
      ..writeByte(10)
      ..write(obj.customerId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReservationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ReservationStatusAdapter extends TypeAdapter<ReservationStatus> {
  @override
  final int typeId = 10;

  @override
  ReservationStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ReservationStatus.pending;
      case 1:
        return ReservationStatus.confirmed;
      case 2:
        return ReservationStatus.seated;
      case 3:
        return ReservationStatus.completed;
      case 4:
        return ReservationStatus.cancelled;
      case 5:
        return ReservationStatus.noShow;
      default:
        return ReservationStatus.pending;
    }
  }

  @override
  void write(BinaryWriter writer, ReservationStatus obj) {
    switch (obj) {
      case ReservationStatus.pending:
        writer.writeByte(0);
        break;
      case ReservationStatus.confirmed:
        writer.writeByte(1);
        break;
      case ReservationStatus.seated:
        writer.writeByte(2);
        break;
      case ReservationStatus.completed:
        writer.writeByte(3);
        break;
      case ReservationStatus.cancelled:
        writer.writeByte(4);
        break;
      case ReservationStatus.noShow:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReservationStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
