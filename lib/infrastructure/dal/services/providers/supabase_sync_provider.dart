import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dwior/domain/main.domains.dart';

class SupabaseSyncProvider implements CloudProvider {
  final String apiUrl;
  final String apiKey;

  SupabaseSyncProvider({required this.apiUrl, required this.apiKey});

  @override
  String get name => 'Supabase';

  Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'apikey': apiKey,
    'Authorization': 'Bearer $apiKey',
    'Prefer': 'resolution=merge-duplicates',
  };

  @override
  Future<void> syncAll(Map<String, List<dynamic>> data) async {
    for (var entry in data.entries) {
      await uploadCollection(entry.key, entry.value);
    }
  }

  @override
  Future<void> uploadCollection(String collection, List<dynamic> data) async {
    // Supabase REST API (PostgREST) supports bulk upsert
    final response = await http.post(
      Uri.parse('$apiUrl/rest/v1/$collection'),
      headers: _headers,
      body: jsonEncode(data),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception(
        'Failed to sync to Supabase ($collection): ${response.body}',
      );
    }
  }

  @override
  Future<List<dynamic>> downloadCollection(String collection) async {
    final response = await http.get(
      Uri.parse('$apiUrl/rest/v1/$collection?select=*'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    } else {
      throw Exception('Failed to download from Supabase: ${response.body}');
    }
  }

  @override
  Future<bool> testConnection() async {
    try {
      final response = await http.get(
        Uri.parse('$apiUrl/rest/v1/'),
        headers: _headers,
      );
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}
