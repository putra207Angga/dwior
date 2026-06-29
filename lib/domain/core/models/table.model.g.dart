// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'table.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ResourceModelAdapter extends TypeAdapter<ResourceModel> {
  @override
  final int typeId = 7;

  @override
  ResourceModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ResourceModel(
      id: fields[0] as String,
      name: fields[1] as String,
      capacity: fields[2] as int,
      status: fields[3] as ResourceStatus,
      currentOrderId: fields[4] as String?,
      positionX: fields[5] as double,
      positionY: fields[6] as double,
      category: fields[7] as String?,
      occupiedSince: fields[8] as DateTime?,
      type: fields[9] as String? ?? "Unit",
    );
  }

  @override
  void write(BinaryWriter writer, ResourceModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.capacity)
      ..writeByte(3)
      ..write(obj.status)
      ..writeByte(4)
      ..write(obj.currentOrderId)
      ..writeByte(5)
      ..write(obj.positionX)
      ..writeByte(6)
      ..write(obj.positionY)
      ..writeByte(7)
      ..write(obj.category)
      ..writeByte(8)
      ..write(obj.occupiedSince)
      ..writeByte(9)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResourceModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ResourceStatusAdapter extends TypeAdapter<ResourceStatus> {
  @override
  final int typeId = 8;

  @override
  ResourceStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ResourceStatus.available;
      case 1:
        return ResourceStatus.occupied;
      case 2:
        return ResourceStatus.reserved;
      case 3:
        return ResourceStatus.maintenance;
      default:
        return ResourceStatus.available;
    }
  }

  @override
  void write(BinaryWriter writer, ResourceStatus obj) {
    switch (obj) {
      case ResourceStatus.available:
        writer.writeByte(0);
        break;
      case ResourceStatus.occupied:
        writer.writeByte(1);
        break;
      case ResourceStatus.reserved:
        writer.writeByte(2);
        break;
      case ResourceStatus.maintenance:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ResourceStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
