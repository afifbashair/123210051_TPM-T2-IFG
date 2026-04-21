import 'dart:convert';
import 'package:http/http.dart' as http;

class CurrencyService {
  static Future<Map<String, dynamic>> getRates() async {
    final res = await http.get(
      Uri.parse('https://api.frankfurter.app/latest?from=IDR'),
    );

    return json.decode(res.body);
  }
}