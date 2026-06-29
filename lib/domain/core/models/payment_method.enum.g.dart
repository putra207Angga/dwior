// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_method.enum.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PaymentMethodAdapter extends TypeAdapter<PaymentMethod> {
  @override
  final int typeId = 0;

  @override
  PaymentMethod read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PaymentMethod.cash;
      case 1:
        return PaymentMethod.debitCard;
      case 2:
        return PaymentMethod.creditCard;
      case 3:
        return PaymentMethod.gopay;
      case 4:
        return PaymentMethod.ovo;
      case 5:
        return PaymentMethod.dana;
      case 6:
        return PaymentMethod.shopeepay;
      case 7:
        return PaymentMethod.qris;
      case 8:
        return PaymentMethod.bankTransfer;
      default:
        return PaymentMethod.cash;
    }
  }

  @override
  void write(BinaryWriter writer, PaymentMethod obj) {
    switch (obj) {
      case PaymentMethod.cash:
        writer.writeByte(0);
        break;
      case PaymentMethod.debitCard:
        writer.writeByte(1);
        break;
      case PaymentMethod.creditCard:
        writer.writeByte(2);
        break;
      case PaymentMethod.gopay:
        writer.writeByte(3);
        break;
      case PaymentMethod.ovo:
        writer.writeByte(4);
        break;
      case PaymentMethod.dana:
        writer.writeByte(5);
        break;
      case PaymentMethod.shopeepay:
        writer.writeByte(6);
        break;
      case PaymentMethod.qris:
        writer.writeByte(7);
        break;
      case PaymentMethod.bankTransfer:
        writer.writeByte(8);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PaymentMethodAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
