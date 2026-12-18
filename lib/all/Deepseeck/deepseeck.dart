
import 'package:http/http.dart' as http;
import 'dart:convert';

class DeepSeekService {
  static const String _apiUrl = "https://api.deepseek.com/v1/chat/completions";
  static const String _apiKey = "sk-ba5745059c2e42c987a430a5c6a7f583"; // Use dotenv in production!

  static Future<Map<String, dynamic>> predictDemand(
      List<Map<String, dynamic>> salesHistory) async {
    final response = await http.post(
      Uri.parse(_apiUrl),
      headers: {
        'Authorization': 'Bearer $_apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "model": "deepseek-chat",
        "messages": [
          {
            "role": "user",
            "content": """
              Analyze this sales data and predict next month's demand per product.
              Return ONLY a JSON array like: 
              [{"product_id": "123", "predicted_sales": 150, "confidence": 0.8}]

              Sales History: ${jsonEncode(salesHistory)}
              """
          }
        ],
        "temperature": 0.3  // Reduce randomness for predictions
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("DeepSeek API Error: ${response.body}");
    }
  }
}