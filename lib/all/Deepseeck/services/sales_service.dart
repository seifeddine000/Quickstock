// lib/services/sales_service.dart
import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/all/Deepseeck/models/sale_model.dart';


class SalesService extends GetxService {
  Future<List<Sale>> fetchSales() async {
    final response = await http.get(
      Uri.parse('http://localhost/jam3iya/vent.php'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.map((json) => Sale.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load sales data');
    }
  }
}