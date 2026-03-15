import 'dart:convert';
import 'package:http/http.dart' as http;

class CostApiService {

  static const String baseUrl = "http://localhost:8000";

  static Future<List<dynamic>> fetchDailyCost() async {

    final response = await http.get(
      Uri.parse("$baseUrl/cost/daily"),
      headers: {"accept": "application/json"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["daily_cost"];
    } else {
      throw Exception("Failed to load cost data");
    }
  }
}
