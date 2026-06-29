import 'package:intl/intl.dart';

class POSFormatter {
  static String formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  static String formatNumber(double value) {
    final formatter = NumberFormat.decimalPattern('id_ID');
    return formatter.format(value);
  }
}
