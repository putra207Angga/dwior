// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SupplierAdapter extends TypeAdapter<Supplier> {
  @override
  final int typeId = 13;

  @override
  Supplier read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Supplier(
      id: fields[0] as String,
      name: fields[1] as String,
      contactPerson: fields[2] as String,
      phone: fields[3] as String,
      email: fields[4] as String?,
      address: fields[5] as String?,
      productCategories: (fields[6] as List).cast<String>(),
      averageLeadTime: fields[7] as double,
      qualityRating: fields[8] as double,
      totalPurchases: fields[9] as double,
      orderCount: fields[10] as int,
      isActive: fields[11] as bool,
      createdAt: fields[12] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Supplier obj) {
    writer
      ..writeByte(13)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.contactPerson)
      ..writeByte(3)
      ..write(obj.phone)
      ..writeByte(4)
      ..write(obj.email)
      ..writeByte(5)
      ..write(obj.address)
      ..writeByte(6)
      ..write(obj.productCategories)
      ..writeByte(7)
      ..write(obj.averageLeadTime)
      ..writeByte(8)
      ..write(obj.qualityRating)
      ..writeByte(9)
      ..write(obj.totalPurchases)
      ..writeByte(10)
      ..write(obj.orderCount)
      ..writeByte(11)
      ..write(obj.isActive)
      ..writeByte(12)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SupplierAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PurchaseOrderAdapter extends TypeAdapter<PurchaseOrder> {
  @override
  final int typeId = 14;

  @override
  PurchaseOrder read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PurchaseOrder(
      id: fields[0] as String,
      supplierId: fields[1] as String,
      supplierName: fields[2] as String,
      items: (fields[3] as List).cast<POItem>(),
      status: fields[4] as POStatus,
      orderDate: fields[5] as DateTime?,
      expectedDeliveryDate: fields[6] as DateTime?,
      actualDeliveryDate: fields[7] as DateTime?,
      totalAmount: fields[8] as double,
      notes: fields[9] as String?,
      createdBy: fields[10] as String,
    );
  }

  @override
  void write(BinaryWriter writer, PurchaseOrder obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.supplierId)
      ..writeByte(2)
      ..write(obj.supplierName)
      ..writeByte(3)
      ..write(obj.items)
      ..writeByte(4)
      ..write(obj.status)
      ..writeByte(5)
      ..write(obj.orderDate)
      ..writeByte(6)
      ..write(obj.expectedDeliveryDate)
      ..writeByte(7)
      ..write(obj.actualDeliveryDate)
      ..writeByte(8)
      ..write(obj.totalAmount)
      ..writeByte(9)
      ..write(obj.notes)
      ..writeByte(10)
      ..write(obj.createdBy);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PurchaseOrderAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class POItemAdapter extends TypeAdapter<POItem> {
  @override
  final int typeId = 15;

  @override
  POItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return POItem(
      productId: fields[0] as String,
      productName: fields[1] as String,
      quantity: fields[2] as double,
      unit: fields[3] as String,
      unitPrice: fields[4] as double,
      receivedQuantity: fields[5] as double?,
    );
  }

  @override
  void write(BinaryWriter writer, POItem obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.productId)
      ..writeByte(1)
      ..write(obj.productName)
      ..writeByte(2)
      ..write(obj.quantity)
      ..writeByte(3)
      ..write(obj.unit)
      ..writeByte(4)
      ..write(obj.unitPrice)
      ..writeByte(5)
      ..write(obj.receivedQuantity);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is POItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class POStatusAdapter extends TypeAdapter<POStatus> {
  @override
  final int typeId = 16;

  @override
  POStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return POStatus.draft;
      case 1:
        return POStatus.sent;
      case 2:
        return POStatus.confirmed;
      case 3:
        return POStatus.partiallyReceived;
      case 4:
        return POStatus.received;
      case 5:
        return POStatus.cancelled;
      default:
        return POStatus.draft;
    }
  }

  @override
  void write(BinaryWriter writer, POStatus obj) {
    switch (obj) {
      case POStatus.draft:
        writer.writeByte(0);
        break;
      case POStatus.sent:
        writer.writeByte(1);
        break;
      case POStatus.confirmed:
        writer.writeByte(2);
        break;
      case POStatus.partiallyReceived:
        writer.writeByte(3);
        break;
      case POStatus.received:
        writer.writeByte(4);
        break;
      case POStatus.cancelled:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is POStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
