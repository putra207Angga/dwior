import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class MidtransService extends GetxService {
  static const String serverKey = 'YOUR_MIDTRANS_SERVER_KEY';
  static const String clientKey = 'YOUR_MIDTRANS_CLIENT_KEY';
  static const bool isProduction = false;

  String get baseUrl => isProduction
      ? 'https://app.midtrans.com'
      : 'https://app.sandbox.midtrans.com';

  String get apiUrl => isProduction
      ? 'https://api.midtrans.com/v2'
      : 'https://api.sandbox.midtrans.com/v2';

  Future<Map<String, dynamic>?> createTransaction({
    required String orderId,
    required double amount,
    required String customerName,
    required String customerEmail,
    required String customerPhone,
  }) async {
    final url = Uri.parse('$apiUrl/charge');
    final auth = 'Basic ${base64Encode(utf8.encode('$serverKey:'))}';

    final body = {
      'payment_type': 'qris',
      'transaction_details': {
        'order_id': orderId,
        'gross_amount': amount.toInt(),
      },
      'customer_details': {
        'first_name': customerName,
        'email': customerEmail,
        'phone': customerPhone,
      },
    };

    try {
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': auth,
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      debugPrint('Midtrans error: $e');
      return null;
    }
  }

  Future<Map<String, dynamic>?> checkStatus(String orderId) async {
    final url = Uri.parse('$apiUrl/$orderId/status');
    final auth = 'Basic ${base64Encode(utf8.encode('$serverKey:'))}';

    try {
      final response = await http.get(
        url,
        headers: {'Accept': 'application/json', 'Authorization': auth},
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      debugPrint('Status check error: $e');
      return null;
    }
  }

  Future<bool> cancelTransaction(String orderId) async {
    final url = Uri.parse('$apiUrl/$orderId/cancel');
    final auth = 'Basic ${base64Encode(utf8.encode('$serverKey:'))}';

    try {
      final response = await http.post(
        url,
        headers: {'Accept': 'application/json', 'Authorization': auth},
      );

      return response.statusCode == 200;
    } catch (e) {
      debugPrint('Cancel error: $e');
      return false;
    }
  }
}

class XenditService extends GetxService {
  static const String apiKey = 'YOUR_XENDIT_API_KEY';
  static const String baseUrl = 'https://api.xendit.co';

  Future<Map<String, dynamic>?> createInvoice({
    required String externalId,
    required double amount,
    required String customerName,
    required String customerEmail,
  }) async {
    final url = Uri.parse('$baseUrl/v2/invoices');
    final auth = 'Basic ${base64Encode(utf8.encode('$apiKey:'))}';

    final body = {
      'external_id': externalId,
      'amount': amount.toInt(),
      'payer_email': customerEmail,
      'description': 'Payment for order $externalId',
      'customer': {'given_names': customerName, 'email': customerEmail},
    };

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', 'Authorization': auth},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      debugPrint('Xendit error: $e');
      return null;
    }
  }

  Future<Map<String, dynamic>?> createQRCode({
    required String externalId,
    required double amount,
  }) async {
    final url = Uri.parse('$baseUrl/qr_codes');
    final auth = 'Basic ${base64Encode(utf8.encode('$apiKey:'))}';

    final body = {
      'external_id': externalId,
      'type': 'DYNAMIC',
      'callback_url': 'https://your-callback-url.com/webhook',
      'amount': amount.toInt(),
    };

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json', 'Authorization': auth},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      debugPrint('QR Code error: $e');
      return null;
    }
  }
}
