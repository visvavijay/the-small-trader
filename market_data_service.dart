import 'dart:convert';
import 'package:http/http.dart' as http;

class MarketDataService {
  Future<Map<String, dynamic>> fetchQuote(String symbol) async {
    // Replace with your preferred NSE/BSE data provider endpoint.
    final url = Uri.parse('https://example.com/api/quote?symbol=$symbol');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to fetch market data');
    }
  }
}
