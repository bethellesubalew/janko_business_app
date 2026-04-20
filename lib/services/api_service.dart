 import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://192.168.30.24:3000";

  static String? token;

  // ==========================
  // HEADERS
  // ==========================
  static Map<String, String> get headers {
    final map = {
      "Content-Type": "application/json",
    };

    if (token != null && token!.isNotEmpty) {
      map["Authorization"] = "Bearer $token";
    }

    return map;
  }

  // ==========================
  // GET BUSINESS ORDERS
  // ==========================
  static Future<List<dynamic>> getBusinessOrders() async {
    final response = await http.get(
      Uri.parse("$baseUrl/api/orders/business/all"),
      headers: headers,
    );

    print("📡 STATUS: ${response.statusCode}");
    print("📦 BODY: ${response.body}");

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load orders");
    }
  }

  // ==========================
  // ACCEPT ORDER (ASSIGN RIDER)
  // ==========================
  static Future<void> acceptOrder(String orderId, String riderId) async {
    final response = await http.patch(
      Uri.parse("$baseUrl/api/orders/assign-rider"),
      headers: headers,
      body: jsonEncode({
        "orderId": orderId,
        "riderId": riderId,
      }),
    );

    print("✅ ACCEPT STATUS: ${response.statusCode}");
    print("📦 ACCEPT BODY: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception("Failed to accept order");
    }
  }
}