import 'package:hive_flutter/hive_flutter.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class HiveService {
  static HiveService? _instance;
  static HiveService get instance => _instance ??= HiveService._();

  HiveService._();

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(PaymentMethodAdapter());
    Hive.registerAdapter(PaymentStatusAdapter());
    Hive.registerAdapter(PaymentAdapter());
    Hive.registerAdapter(BranchAdapter());
    Hive.registerAdapter(OnlineOrderAdapter());
    Hive.registerAdapter(OnlineOrderItemAdapter());
    Hive.registerAdapter(DeliveryInfoAdapter());
    Hive.registerAdapter(OrderSourceAdapter());
    Hive.registerAdapter(OnlineOrderStatusAdapter());

    // Open boxes
    await Hive.openBox<Payment>('payments');
    await Hive.openBox('orders_queue');
    await Hive.openBox('sync_queue');
    await Hive.openBox('settings');
    await Hive.openBox('customers');
    await Hive.openBox('sync_metadata'); // Stores last sync timestamps
    await Hive.openBox('change_tracker'); // Stores IDs that need syncing
  }

  // Payments Box
  Box<Payment> get paymentsBox => Hive.box<Payment>('payments');

  // Orders Queue Box (for offline orders)
  Box get ordersQueueBox => Hive.box('orders_queue');

  // Sync Queue Box
  Box get syncQueueBox => Hive.box('sync_queue');

  // Settings Box
  Box get settingsBox => Hive.box('settings');

  // Customers Box
  Box get customersBox => Hive.box('customers');

  // Sync Metadata Box
  Box get syncMetadataBox => Hive.box('sync_metadata');

  // Change Tracker Box
  Box get changeTrackerBox => Hive.box('change_tracker');

  // Helper methods
  Future<void> savePayment(Payment payment) async {
    await paymentsBox.put(payment.id, payment);
    await markAsDirty('payments', payment.id);
  }

  Payment? getPayment(String id) {
    return paymentsBox.get(id);
  }

  List<Payment> getAllPayments() {
    return paymentsBox.values.toList();
  }

  Future<void> queueOrder(Map<String, dynamic> orderData) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    await ordersQueueBox.put(timestamp, orderData);
  }

  List<MapEntry<dynamic, dynamic>> getPendingOrders() {
    return ordersQueueBox.toMap().entries.toList();
  }

  Future<void> clearPendingOrder(String key) async {
    await ordersQueueBox.delete(key);
  }

  Future<void> saveSetting(String key, dynamic value) async {
    await settingsBox.put(key, value);
  }

  dynamic getSetting(String key, {dynamic defaultValue}) {
    return settingsBox.get(key, defaultValue: defaultValue);
  }

  // Incremental Sync Helpers
  Future<void> markAsDirty(String collection, String id) async {
    final List<String> dirtyIds = List<String>.from(
      changeTrackerBox.get(collection, defaultValue: []),
    );
    if (!dirtyIds.contains(id)) {
      dirtyIds.add(id);
      await changeTrackerBox.put(collection, dirtyIds);
    }
  }

  List<String> getDirtyIds(String collection) {
    return List<String>.from(
      changeTrackerBox.get(collection, defaultValue: []),
    );
  }

  Future<void> clearDirtyIds(String collection, List<String> ids) async {
    final List<String> dirtyIds = List<String>.from(
      changeTrackerBox.get(collection, defaultValue: []),
    );
    dirtyIds.removeWhere((id) => ids.contains(id));
    await changeTrackerBox.put(collection, dirtyIds);
  }

  Future<void> updateLastSync(String collection) async {
    await syncMetadataBox.put(collection, DateTime.now().toIso8601String());
  }

  DateTime? getLastSync(String collection) {
    final String? timestamp = syncMetadataBox.get(collection);
    return timestamp != null ? DateTime.parse(timestamp) : null;
  }

  Future<void> clearAll() async {
    await paymentsBox.clear();
    await ordersQueueBox.clear();
    await syncQueueBox.clear();
    await customersBox.clear();
  }
}
