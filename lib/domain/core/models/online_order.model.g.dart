// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online_order.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class OnlineOrderAdapter extends TypeAdapter<OnlineOrder> {
  @override
  final int typeId = 25;

  @override
  OnlineOrder read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OnlineOrder(
      id: fields[0] as String,
      source: fields[1] as OrderSource,
      externalOrderId: fields[2] as String,
      customerName: fields[3] as String,
      customerPhone: fields[4] as String,
      items: (fields[5] as List).cast<OnlineOrderItem>(),
      totalAmount: fields[6] as double,
      status: fields[7] as OnlineOrderStatus,
      delivery: fields[8] as DeliveryInfo?,
      orderTime: fields[9] as DateTime?,
      acceptedTime: fields[10] as DateTime?,
      readyTime: fields[11] as DateTime?,
      completedTime: fields[12] as DateTime?,
      notes: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, OnlineOrder obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.source)
      ..writeByte(2)
      ..write(obj.externalOrderId)
      ..writeByte(3)
      ..write(obj.customerName)
      ..writeByte(4)
      ..write(obj.customerPhone)
      ..writeByte(5)
      ..write(obj.items)
      ..writeByte(6)
      ..write(obj.totalAmount)
      ..writeByte(7)
      ..write(obj.status)
      ..writeByte(8)
      ..write(obj.delivery)
      ..writeByte(9)
      ..write(obj.orderTime)
      ..writeByte(10)
      ..write(obj.acceptedTime)
      ..writeByte(11)
      ..write(obj.readyTime)
      ..writeByte(12)
      ..write(obj.completedTime)
      ..writeByte(13)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnlineOrderAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OnlineOrderItemAdapter extends TypeAdapter<OnlineOrderItem> {
  @override
  final int typeId = 26;

  @override
  OnlineOrderItem read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return OnlineOrderItem(
      productId: fields[0] as String,
      productName: fields[1] as String,
      quantity: fields[2] as int,
      price: fields[3] as double,
      notes: fields[4] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, OnlineOrderItem obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.productId)
      ..writeByte(1)
      ..write(obj.productName)
      ..writeByte(2)
      ..write(obj.quantity)
      ..writeByte(3)
      ..write(obj.price)
      ..writeByte(4)
      ..write(obj.notes);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnlineOrderItemAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DeliveryInfoAdapter extends TypeAdapter<DeliveryInfo> {
  @override
  final int typeId = 27;

  @override
  DeliveryInfo read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DeliveryInfo(
      address: fields[0] as String,
      driverName: fields[1] as String?,
      driverPhone: fields[2] as String?,
      deliveryFee: fields[3] as double?,
      estimatedArrival: fields[4] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, DeliveryInfo obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.address)
      ..writeByte(1)
      ..write(obj.driverName)
      ..writeByte(2)
      ..write(obj.driverPhone)
      ..writeByte(3)
      ..write(obj.deliveryFee)
      ..writeByte(4)
      ..write(obj.estimatedArrival);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeliveryInfoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OrderSourceAdapter extends TypeAdapter<OrderSource> {
  @override
  final int typeId = 28;

  @override
  OrderSource read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return OrderSource.gofood;
      case 1:
        return OrderSource.grabfood;
      case 2:
        return OrderSource.shopeefood;
      case 3:
        return OrderSource.website;
      case 4:
        return OrderSource.whatsapp;
      default:
        return OrderSource.gofood;
    }
  }

  @override
  void write(BinaryWriter writer, OrderSource obj) {
    switch (obj) {
      case OrderSource.gofood:
        writer.writeByte(0);
        break;
      case OrderSource.grabfood:
        writer.writeByte(1);
        break;
      case OrderSource.shopeefood:
        writer.writeByte(2);
        break;
      case OrderSource.website:
        writer.writeByte(3);
        break;
      case OrderSource.whatsapp:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrderSourceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class OnlineOrderStatusAdapter extends TypeAdapter<OnlineOrderStatus> {
  @override
  final int typeId = 29;

  @override
  OnlineOrderStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return OnlineOrderStatus.pending;
      case 1:
        return OnlineOrderStatus.accepted;
      case 2:
        return OnlineOrderStatus.preparing;
      case 3:
        return OnlineOrderStatus.ready;
      case 4:
        return OnlineOrderStatus.pickedUp;
      case 5:
        return OnlineOrderStatus.delivered;
      case 6:
        return OnlineOrderStatus.cancelled;
      default:
        return OnlineOrderStatus.pending;
    }
  }

  @override
  void write(BinaryWriter writer, OnlineOrderStatus obj) {
    switch (obj) {
      case OnlineOrderStatus.pending:
        writer.writeByte(0);
        break;
      case OnlineOrderStatus.accepted:
        writer.writeByte(1);
        break;
      case OnlineOrderStatus.preparing:
        writer.writeByte(2);
        break;
      case OnlineOrderStatus.ready:
        writer.writeByte(3);
        break;
      case OnlineOrderStatus.pickedUp:
        writer.writeByte(4);
        break;
      case OnlineOrderStatus.delivered:
        writer.writeByte(5);
        break;
      case OnlineOrderStatus.cancelled:
        writer.writeByte(6);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OnlineOrderStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
