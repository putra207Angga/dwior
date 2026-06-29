import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dwior/domain/main.domains.dart';

class CustomRESTSyncProvider implements CloudProvider {
  final String apiUrl;
  final String apiKey;

  CustomRESTSyncProvider({required this.apiUrl, required this.apiKey});

  @override
  String get name => 'Custom REST API';

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $apiKey',
  };

  @override
  Future<void> syncAll(Map<String, List<dynamic>> data) async {
    final response = await http.post(
      Uri.parse('$apiUrl/sync-all'),
      headers: _headers,
      body: jsonEncode(data),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to sync to custom server: ${response.body}');
    }
  }

  @override
  Future<void> uploadCollection(String collection, List<dynamic> data) async {
    final response = await http.post(
      Uri.parse('$apiUrl/upload/$collection'),
      headers: _headers,
      body: jsonEncode(data),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to upload collection: ${response.body}');
    }
  }

  @override
  Future<List<dynamic>> downloadCollection(String collection) async {
    final response = await http.get(
      Uri.parse('$apiUrl/download/$collection'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    } else {
      throw Exception('Failed to download collection: ${response.body}');
    }
  }

  @override
  Future<bool> testConnection() async {
    try {
      final response = await http.get(
        Uri.parse('$apiUrl/health'),
        headers: _headers,
      );
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
