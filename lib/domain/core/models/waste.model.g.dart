// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waste.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class WasteAdapter extends TypeAdapter<Waste> {
  @override
  final int typeId = 24;

  @override
  Waste read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Waste(
      id: fields[0] as String,
      productId: fields[1] as String,
      productName: fields[2] as String,
      quantity: fields[3] as double,
      unit: fields[4] as String,
      type: fields[5] as WasteType,
      estimatedCost: fields[6] as double,
      recordedAt: fields[7] as DateTime,
      notes: fields[8] as String?,
      recordedBy: fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Waste obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.productId)
      ..writeByte(2)
      ..write(obj.productName)
      ..writeByte(3)
      ..write(obj.quantity)
      ..writeByte(4)
      ..write(obj.unit)
      ..writeByte(5)
      ..write(obj.type)
      ..writeByte(6)
      ..write(obj.estimatedCost)
      ..writeByte(7)
      ..write(obj.recordedAt)
      ..writeByte(8)
      ..write(obj.notes)
      ..writeByte(9)
      ..write(obj.recordedBy);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WasteAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class WasteTypeAdapter extends TypeAdapter<WasteType> {
  @override
  final int typeId = 23;

  @override
  WasteType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return WasteType.spoilage;
      case 1:
        return WasteType.damage;
      case 2:
        return WasteType.expiration;
      case 3:
        return WasteType.overproduction;
      case 4:
        return WasteType.other;
      default:
        return WasteType.spoilage;
    }
  }

  @override
  void write(BinaryWriter writer, WasteType obj) {
    switch (obj) {
      case WasteType.spoilage:
        writer.writeByte(0);
        break;
      case WasteType.damage:
        writer.writeByte(1);
        break;
      case WasteType.expiration:
        writer.writeByte(2);
        break;
      case WasteType.overproduction:
        writer.writeByte(3);
        break;
      case WasteType.other:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WasteTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
