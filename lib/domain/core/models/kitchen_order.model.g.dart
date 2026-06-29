// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kitchen_order.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class KitchenOrderItemAdapter extends TypeAdapter<KitchenOrderItem> {
  @override
  final int typeId = 21;

  @override
  KitchenOrderItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return KitchenOrderItem(
      productId: fields[0] as String,
      productName: fields[1] as String,
      quantity: fields[2] as int,
      notes: fields[3] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, KitchenOrderItem obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.productId)
      ..writeByte(1)
      ..write(obj.productName)
      ..writeByte(2)
      ..write(obj.quantity)
      ..writeByte(3)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KitchenOrderItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class KitchenOrderAdapter extends TypeAdapter<KitchenOrder> {
  @override
  final int typeId = 22;

  @override
  KitchenOrder read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return KitchenOrder(
      id: fields[0] as String,
      orderNumber: fields[1] as String,
      items: (fields[2] as List).cast<KitchenOrderItem>(),
      status: fields[3] as KitchenOrderStatus,
      createdAt: fields[4] as DateTime,
      startedAt: fields[5] as DateTime?,
      completedAt: fields[6] as DateTime?,
      tableNumber: fields[7] as String?,
      customerName: fields[8] as String?,
      priority: fields[9] as int,
    );
  }

  @override
  void write(BinaryWriter writer, KitchenOrder obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.orderNumber)
      ..writeByte(2)
      ..write(obj.items)
      ..writeByte(3)
      ..write(obj.status)
      ..writeByte(4)
      ..write(obj.createdAt)
      ..writeByte(5)
      ..write(obj.startedAt)
      ..writeByte(6)
      ..write(obj.completedAt)
      ..writeByte(7)
      ..write(obj.tableNumber)
      ..writeByte(8)
      ..write(obj.customerName)
      ..writeByte(9)
      ..write(obj.priority);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KitchenOrderAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class KitchenOrderStatusAdapter extends TypeAdapter<KitchenOrderStatus> {
  @override
  final int typeId = 20;

  @override
  KitchenOrderStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return KitchenOrderStatus.newOrder;
      case 1:
        return KitchenOrderStatus.preparing;
      case 2:
        return KitchenOrderStatus.ready;
      case 3:
        return KitchenOrderStatus.served;
      default:
        return KitchenOrderStatus.newOrder;
    }
  }

  @override
  void write(BinaryWriter writer, KitchenOrderStatus obj) {
    switch (obj) {
      case KitchenOrderStatus.newOrder:
        writer.writeByte(0);
        break;
      case KitchenOrderStatus.preparing:
        writer.writeByte(1);
        break;
      case KitchenOrderStatus.ready:
        writer.writeByte(2);
        break;
      case KitchenOrderStatus.served:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is KitchenOrderStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
