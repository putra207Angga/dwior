// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo.model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PromoAdapter extends TypeAdapter<Promo> {
  @override
  final int typeId = 6;

  @override
  Promo read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Promo(
      id: fields[0] as String,
      name: fields[1] as String,
      description: fields[2] as String?,
      type: fields[3] as PromoType,
      value: fields[4] as double,
      startDate: fields[5] as DateTime,
      endDate: fields[6] as DateTime,
      applicableProducts: (fields[7] as List?)?.cast<String>(),
      applicableCategories: (fields[8] as List?)?.cast<String>(),
      minimumPurchase: fields[9] as double?,
      maxUsage: fields[10] as int?,
      currentUsage: fields[11] as int,
      isActive: fields[12] as bool,
      promoCode: fields[13] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Promo obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.value)
      ..writeByte(5)
      ..write(obj.startDate)
      ..writeByte(6)
      ..write(obj.endDate)
      ..writeByte(7)
      ..write(obj.applicableProducts)
      ..writeByte(8)
      ..write(obj.applicableCategories)
      ..writeByte(9)
      ..write(obj.minimumPurchase)
      ..writeByte(10)
      ..write(obj.maxUsage)
      ..writeByte(11)
      ..write(obj.currentUsage)
      ..writeByte(12)
      ..write(obj.isActive)
      ..writeByte(13)
      ..write(obj.promoCode);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PromoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PromoTypeAdapter extends TypeAdapter<PromoType> {
  @override
  final int typeId = 5;

  @override
  PromoType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PromoType.percentage;
      case 1:
        return PromoType.fixedAmount;
      case 2:
        return PromoType.buyOneGetOne;
      case 3:
        return PromoType.bundle;
      case 4:
        return PromoType.happyHour;
      default:
        return PromoType.percentage;
    }
  }

  @override
  void write(BinaryWriter writer, PromoType obj) {
    switch (obj) {
      case PromoType.percentage:
        writer.writeByte(0);
        break;
      case PromoType.fixedAmount:
        writer.writeByte(1);
        break;
      case PromoType.buyOneGetOne:
        writer.writeByte(2);
        break;
      case PromoType.bundle:
        writer.writeByte(3);
        break;
      case PromoType.happyHour:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PromoTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
