part of 'main.interfaces.dart';

abstract class CloudProvider {
  String get name;

  /// Sync all major collections (products, transactions, etc.)
  Future<void> syncAll(Map<String, List<dynamic>> data);

  /// Upload a specific collection
  Future<void> uploadCollection(String collection, List<dynamic> data);

  /// Download a specific collection
  Future<List<dynamic>> downloadCollection(String collection);

  /// Test connection to the provider
  Future<bool> testConnection();
}
