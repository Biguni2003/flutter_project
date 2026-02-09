import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String apiUrl =
      'https://api.jsonbin.io/v3/qs/69889d4dd0ea881f40aa2e2b';

  // ONLINE
  static Future<List<dynamic>> fetchFoodsOnline() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['foods'];
    } else {
      throw Exception('API failed');
    }
  }

  // OFFLINE FALLBACK
  static Future<List<dynamic>> fetchFoodsOffline() async {
    final jsonString =
    await rootBundle.loadString('assets/data/foods.json');
    final data = json.decode(jsonString);
    return data['foods'];
  }
}
