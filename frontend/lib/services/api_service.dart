import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/item_model.dart';

class ApiService {
  final String baseUrl;
  final http.Client _client;

  ApiService({
    this.baseUrl = 'http://127.0.0.1:8080/api',
    http.Client? client,
  }) : _client = client ?? http.Client();

  Future<bool> checkHealth() async {
    try {
      final response = await _client
          .get(Uri.parse('$baseUrl/health'))
          .timeout(const Duration(seconds: 3));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Future<List<CheckivaItem>> fetchItems() async {
    final response = await _client.get(Uri.parse('$baseUrl/items'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load items (${response.statusCode})');
    }
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final list = decoded['items'] as List<dynamic>? ?? [];
    return list
        .map((e) => CheckivaItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<CheckivaItem> createItem(CheckivaItem item) async {
    final response = await _client.post(
      Uri.parse('$baseUrl/items'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(item.toJson()),
    );
    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Failed to create item (${response.statusCode})');
    }
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return CheckivaItem.fromJson(decoded);
  }

  Future<void> deleteItem(int id) async {
    final response = await _client.delete(Uri.parse('$baseUrl/items/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Failed to delete item (${response.statusCode})');
    }
  }

  void dispose() {
    _client.close();
  }
}
