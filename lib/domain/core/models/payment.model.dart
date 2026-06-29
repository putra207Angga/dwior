import 'package:hive/hive.dart';
import 'payment_method.enum.dart';

part 'payment.model.g.dart';

@HiveType(typeId: 1)
enum PaymentStatus {
  @HiveField(0)
  pending,

  @HiveField(1)
  processing,

  @HiveField(2)
  success,

  @HiveField(3)
  failed,

  @HiveField(4)
  refunded,
}

@HiveType(typeId: 2)
class Payment extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final PaymentMethod method;

  @HiveField(2)
  final double amount;

  @HiveField(3)
  final String? transactionId;

  @HiveField(4)
  PaymentStatus status;

  @HiveField(5)
  final DateTime timestamp;

  @HiveField(6)
  final String? orderId;

  @HiveField(7)
  final Map<String, dynamic>? metadata;

  Payment({
    required this.id,
    required this.method,
    required this.amount,
    this.transactionId,
    required this.status,
    required this.timestamp,
    this.orderId,
    this.metadata,
  });

  Payment copyWith({
    String? id,
    PaymentMethod? method,
    double? amount,
    String? transactionId,
    PaymentStatus? status,
    DateTime? timestamp,
    String? orderId,
    Map<String, dynamic>? metadata,
  }) {
    return Payment(
      id: id ?? this.id,
      method: method ?? this.method,
      amount: amount ?? this.amount,
      transactionId: transactionId ?? this.transactionId,
      status: status ?? this.status,
      timestamp: timestamp ?? this.timestamp,
      orderId: orderId ?? this.orderId,
      metadata: metadata ?? this.metadata,
    );
  }
}
