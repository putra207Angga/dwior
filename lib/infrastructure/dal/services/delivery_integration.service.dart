import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class DeliveryIntegrationService extends GetxService {
  // GoFood Integration
  Future<Map<String, dynamic>?> acceptGoFoodOrder(String orderId) async {
    final url = Uri.parse('https://api.gofood.co.id/v1/orders/$orderId/accept');

    try {
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer YOUR_GOFOOD_TOKEN',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      debugPrint('GoFood error: $e');
      return null;
    }
  }

  // GrabFood Integration
  Future<Map<String, dynamic>?> acceptGrabFoodOrder(String orderId) async {
    final url = Uri.parse(
      'https://partner-api.grab.com/grabfood/v1/order/$orderId/accept',
    );

    try {
      final response = await http.put(
        url,
        headers: {
          'Authorization': 'Bearer YOUR_GRABFOOD_TOKEN',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      debugPrint('GrabFood error: $e');
      return null;
    }
  }

  // ShopeeFood Integration
  Future<Map<String, dynamic>?> acceptShopeeFoodOrder(String orderId) async {
    final url = Uri.parse(
      'https://partner.shopeefood.vn/api/v1/orders/$orderId/accept',
    );

    try {
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer YOUR_SHOPEEFOOD_TOKEN',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      debugPrint('ShopeeFood error: $e');
      return null;
    }
  }

  // Track delivery status
  Future<Map<String, dynamic>?> trackDelivery(
    String platform,
    String orderId,
  ) async {
    switch (platform.toLowerCase()) {
      case 'gofood':
        return _trackGoFood(orderId);
      case 'grabfood':
        return _trackGrabFood(orderId);
      case 'shopeefood':
        return _trackShopeeFood(orderId);
      default:
        return null;
    }
  }

  Future<Map<String, dynamic>?> _trackGoFood(String orderId) async {
    final url = Uri.parse(
      'https://api.gofood.co.id/v1/orders/$orderId/tracking',
    );

    try {
      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer YOUR_GOFOOD_TOKEN'},
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<Map<String, dynamic>?> _trackGrabFood(String orderId) async {
    final url = Uri.parse(
      'https://partner-api.grab.com/grabfood/v1/order/$orderId',
    );

    try {
      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer YOUR_GRABFOOD_TOKEN'},
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<Map<String, dynamic>?> _trackShopeeFood(String orderId) async {
    final url = Uri.parse(
      'https://partner.shopeefood.vn/api/v1/orders/$orderId',
    );

    try {
      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer YOUR_SHOPEEFOOD_TOKEN'},
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
