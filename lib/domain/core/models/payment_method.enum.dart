import 'package:hive/hive.dart';

part 'payment_method.enum.g.dart';

@HiveType(typeId: 0)
enum PaymentMethod {
  @HiveField(0)
  cash,

  @HiveField(1)
  debitCard,

  @HiveField(2)
  creditCard,

  @HiveField(3)
  gopay,

  @HiveField(4)
  ovo,

  @HiveField(5)
  dana,

  @HiveField(6)
  shopeepay,

  @HiveField(7)
  qris,

  @HiveField(8)
  bankTransfer,
}

extension PaymentMethodExtension on PaymentMethod {
  String get displayName {
    switch (this) {
      case PaymentMethod.cash:
        return 'Tunai';
      case PaymentMethod.debitCard:
        return 'Kartu Debit';
      case PaymentMethod.creditCard:
        return 'Kartu Kredit';
      case PaymentMethod.gopay:
        return 'GoPay';
      case PaymentMethod.ovo:
        return 'OVO';
      case PaymentMethod.dana:
        return 'DANA';
      case PaymentMethod.shopeepay:
        return 'ShopeePay';
      case PaymentMethod.qris:
        return 'QRIS';
      case PaymentMethod.bankTransfer:
        return 'Transfer Bank';
    }
  }

  String get iconPath {
    switch (this) {
      case PaymentMethod.cash:
        return 'assets/icons/cash.png';
      case PaymentMethod.gopay:
        return 'assets/icons/gopay.png';
      case PaymentMethod.ovo:
        return 'assets/icons/ovo.png';
      case PaymentMethod.dana:
        return 'assets/icons/dana.png';
      case PaymentMethod.shopeepay:
        return 'assets/icons/shopeepay.png';
      case PaymentMethod.qris:
        return 'assets/icons/qris.png';
      default:
        return 'assets/icons/card.png';
    }
  }
}
