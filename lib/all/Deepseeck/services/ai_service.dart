// lib/services/ai_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:quickcounts/all/Deepseeck/models/sale_model.dart';import 'package:quickcounts/all/Deepseeck/models/sale_model.dart';


class AIService extends GetxService {
  final String _apiKey = 'YOUR_DEEPSEEK_API_KEY';

  // Add the missing prompt builder method
  String _buildPrompt(List<Sale> sales) {
    return """
    As an inventory AI, analyze this sales data and:
    1. Predict next month's demand per product (include confidence score)
    2. Identify products needing reorder (stock < predicted_demand * 1.2)
    3. Flag slow-moving items (< 5 sales/month)

    Return STRICT JSON format without markdown or additional text:
    {
      "predictions": [
        {"product_id": "xxx", "product_name": "xxx", "predicted_sales": X, "confidence": 0.X}
      ],
      "reorders": ["code1", "code2"],
      "slow_movers": ["code3"]
    }

    Sales Data (Last 3 months):
    ${jsonEncode(sales.map((s) => {
      'product_id': s.codebar,
      'product_name': s.productName,
      'date': s.date.toIso8601String(),
      'quantity': s.quantity,
    }).toList())}
    """;
  }

  Future<Map<String, dynamic>> getPredictions(List<Sale> sales) async {
    final response = await http.post(
      Uri.parse('https://api.deepseek.com/v1/chat/completions'),
      headers: {
        'Authorization': 'Bearer $_apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "model": "deepseek-chat",
        "messages": [{"role": "user", "content": _buildPrompt(sales)}],
        "temperature": 0.3,
        "response_format": {"type": "json_object"}  // Force JSON response
      }),
    );

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      return jsonDecode(jsonResponse['choices'][0]['message']['content']);
    } else {
      throw Exception('API Error: ${response.statusCode}');
    }
  }
}