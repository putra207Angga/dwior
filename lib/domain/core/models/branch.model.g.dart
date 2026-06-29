// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BranchAdapter extends TypeAdapter<Branch> {
  @override
  final int typeId = 21;

  @override
  Branch read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Branch(
      id: fields[0] as String,
      name: fields[1] as String,
      address: fields[2] as String,
      phone: fields[3] as String,
      email: fields[4] as String?,
      timezone: fields[5] as String,
      isActive: fields[6] as bool,
      managerId: fields[7] as String?,
      managerName: fields[8] as String?,
      openingDate: fields[9] as DateTime?,
      settings: (fields[10] as Map?)?.cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, Branch obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.address)
      ..writeByte(3)
      ..write(obj.phone)
      ..writeByte(4)
      ..write(obj.email)
      ..writeByte(5)
      ..write(obj.timezone)
      ..writeByte(6)
      ..write(obj.isActive)
      ..writeByte(7)
      ..write(obj.managerId)
      ..writeByte(8)
      ..write(obj.managerName)
      ..writeByte(9)
      ..write(obj.openingDate)
      ..writeByte(10)
      ..write(obj.settings);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BranchAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StockTransferAdapter extends TypeAdapter<StockTransfer> {
  @override
  final int typeId = 22;

  @override
  StockTransfer read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return StockTransfer(
      id: fields[0] as String,
      fromBranchId: fields[1] as String,
      fromBranchName: fields[2] as String,
      toBranchId: fields[3] as String,
      toBranchName: fields[4] as String,
      items: (fields[5] as List).cast<TransferItem>(),
      status: fields[6] as TransferStatus,
      requestDate: fields[7] as DateTime?,
      sentDate: fields[8] as DateTime?,
      receivedDate: fields[9] as DateTime?,
      requestedBy: fields[10] as String,
      notes: fields[11] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, StockTransfer obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.fromBranchId)
      ..writeByte(2)
      ..write(obj.fromBranchName)
      ..writeByte(3)
      ..write(obj.toBranchId)
      ..writeByte(4)
      ..write(obj.toBranchName)
      ..writeByte(5)
      ..write(obj.items)
      ..writeByte(6)
      ..write(obj.status)
      ..writeByte(7)
      ..write(obj.requestDate)
      ..writeByte(8)
      ..write(obj.sentDate)
      ..writeByte(9)
      ..write(obj.receivedDate)
      ..writeByte(10)
      ..write(obj.requestedBy)
      ..writeByte(11)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StockTransferAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TransferItemAdapter extends TypeAdapter<TransferItem> {
  @override
  final int typeId = 23;

  @override
  TransferItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TransferItem(
      productId: fields[0] as String,
      productName: fields[1] as String,
      requestedQuantity: fields[2] as double,
      sentQuantity: fields[3] as double?,
      receivedQuantity: fields[4] as double?,
      unit: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TransferItem obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.productId)
      ..writeByte(1)
      ..write(obj.productName)
      ..writeByte(2)
      ..write(obj.requestedQuantity)
      ..writeByte(3)
      ..write(obj.sentQuantity)
      ..writeByte(4)
      ..write(obj.receivedQuantity)
      ..writeByte(5)
      ..write(obj.unit);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransferItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class TransferStatusAdapter extends TypeAdapter<TransferStatus> {
  @override
  final int typeId = 24;

  @override
  TransferStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return TransferStatus.pending;
      case 1:
        return TransferStatus.approved;
      case 2:
        return TransferStatus.sent;
      case 3:
        return TransferStatus.received;
      case 4:
        return TransferStatus.cancelled;
      default:
        return TransferStatus.pending;
    }
  }

  @override
  void write(BinaryWriter writer, TransferStatus obj) {
    switch (obj) {
      case TransferStatus.pending:
        writer.writeByte(0);
        break;
      case TransferStatus.approved:
        writer.writeByte(1);
        break;
      case TransferStatus.sent:
        writer.writeByte(2);
        break;
      case TransferStatus.received:
        writer.writeByte(3);
        break;
      case TransferStatus.cancelled:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransferStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
