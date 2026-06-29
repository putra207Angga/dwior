// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CustomerAdapter extends TypeAdapter<Customer> {
  @override
  final int typeId = 4;

  @override
  Customer read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Customer(
      id: fields[0] as String,
      name: fields[1] as String,
      phone: fields[2] as String?,
      email: fields[3] as String?,
      tier: fields[4] as LoyaltyTier,
      points: fields[5] as int,
      joinDate: fields[6] as DateTime,
      birthday: fields[7] as DateTime?,
      orderHistory: (fields[8] as List?)?.cast<String>(),
      totalSpent: fields[9] as double,
      lastVisitDate: fields[10] as DateTime?,
      tags: (fields[11] as List?)?.cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, Customer obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.phone)
      ..writeByte(3)
      ..write(obj.email)
      ..writeByte(4)
      ..write(obj.tier)
      ..writeByte(5)
      ..write(obj.points)
      ..writeByte(6)
      ..write(obj.joinDate)
      ..writeByte(7)
      ..write(obj.birthday)
      ..writeByte(8)
      ..write(obj.orderHistory)
      ..writeByte(9)
      ..write(obj.totalSpent)
      ..writeByte(10)
      ..write(obj.lastVisitDate)
      ..writeByte(11)
      ..write(obj.tags);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CustomerAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class LoyaltyTierAdapter extends TypeAdapter<LoyaltyTier> {
  @override
  final int typeId = 3;

  @override
  LoyaltyTier read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return LoyaltyTier.bronze;
      case 1:
        return LoyaltyTier.silver;
      case 2:
        return LoyaltyTier.gold;
      case 3:
        return LoyaltyTier.platinum;
      default:
        return LoyaltyTier.bronze;
    }
  }

  @override
  void write(BinaryWriter writer, LoyaltyTier obj) {
    switch (obj) {
      case LoyaltyTier.bronze:
        writer.writeByte(0);
        break;
      case LoyaltyTier.silver:
        writer.writeByte(1);
        break;
      case LoyaltyTier.gold:
        writer.writeByte(2);
        break;
      case LoyaltyTier.platinum:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LoyaltyTierAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
