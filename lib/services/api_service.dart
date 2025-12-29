import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      "https://carbon-backend-bbve.onrender.com";

  static Future<Map<String, dynamic>> calculateCarbon(
      Map<String, dynamic> payload) async {
    final response = await http.post(
      Uri.parse('$baseUrl/calculate'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to calculate carbon footprint");
    }
  }
}
