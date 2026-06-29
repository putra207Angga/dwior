// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_alert.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class InventoryAlertAdapter extends TypeAdapter<InventoryAlert> {
  @override
  final int typeId = 26;

  @override
  InventoryAlert read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return InventoryAlert(
      id: fields[0] as String,
      productId: fields[1] as String,
      productName: fields[2] as String,
      currentStock: fields[3] as double,
      minimumStock: fields[4] as double,
      unit: fields[5] as String,
      severity: fields[6] as AlertSeverity,
      createdAt: fields[7] as DateTime,
      isResolved: fields[8] as bool,
      resolvedAt: fields[9] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, InventoryAlert obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.productId)
      ..writeByte(2)
      ..write(obj.productName)
      ..writeByte(3)
      ..write(obj.currentStock)
      ..writeByte(4)
      ..write(obj.minimumStock)
      ..writeByte(5)
      ..write(obj.unit)
      ..writeByte(6)
      ..write(obj.severity)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.isResolved)
      ..writeByte(9)
      ..write(obj.resolvedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is InventoryAlertAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AlertSeverityAdapter extends TypeAdapter<AlertSeverity> {
  @override
  final int typeId = 25;

  @override
  AlertSeverity read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AlertSeverity.low;
      case 1:
        return AlertSeverity.medium;
      case 2:
        return AlertSeverity.high;
      case 3:
        return AlertSeverity.critical;
      default:
        return AlertSeverity.low;
    }
  }

  @override
  void write(BinaryWriter writer, AlertSeverity obj) {
    switch (obj) {
      case AlertSeverity.low:
        writer.writeByte(0);
        break;
      case AlertSeverity.medium:
        writer.writeByte(1);
        break;
      case AlertSeverity.high:
        writer.writeByte(2);
        break;
      case AlertSeverity.critical:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AlertSeverityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
