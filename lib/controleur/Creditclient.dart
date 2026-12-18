// controllers/credit_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/Model/clientCredit.dart';
import 'dart:convert';

class CreditController extends GetxController {
  var isLoading = true.obs;
  var creditList = <Credit>[].obs;
  var filteredList = <Credit>[].obs;
  var creditSummary = CreditSummary(
    totalCredit: 0,
    totalPaiements: 0,
    soldeActuel: 0,
    nombreOperations: 0,
  ).obs;

  var selectedClientId = Rxn<int>();
  var searchText = ''.obs;
  var filterType = 'all'.obs; // 'all', 'credit', 'paiement', 'ajustement'
  var startDate = ''.obs;
  var endDate = ''.obs;

  final String baseUrl = "http://localhost/jam3iya";

  // Fetch credits by client
  Future<void> fetchCreditsByClient(int clientId, {
    String? startDate,
    String? endDate,
    String? typeOperation,
  }) async {
    try {
      isLoading(true);
      selectedClientId.value = clientId;

      var url = "$baseUrl/Crediclient.php?action=by_client&client_id=$clientId";
      if (startDate != null && endDate != null) {
        url += "&start_date=$startDate&end_date=$endDate";
      }
      if (typeOperation != null && typeOperation != 'all') {
        url += "&type_operation=$typeOperation";
      }

      var response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        creditList.assignAll(
            jsonResponse.map((data) => Credit.fromJson(data)).toList()
        );
        filteredList.assignAll(creditList);

        // Fetch summary
        await fetchCreditSummary(clientId);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load credits: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading(false);
    }
  }

  // Fetch credit summary for a client
  Future<void> fetchCreditSummary(int clientId) async {
    try {
      var url = Uri.parse("$baseUrl/Crediclient.php?action=summary&client_id=$clientId");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        creditSummary.value = CreditSummary(
          totalCredit: double.parse(jsonResponse['total_credit']?.toString() ?? '0'),
          totalPaiements: double.parse(jsonResponse['total_paiements']?.toString() ?? '0'),
          soldeActuel: double.parse(jsonResponse['solde_actuel']?.toString() ?? '0'),
          nombreOperations: int.parse(jsonResponse['nombre_operations']?.toString() ?? '0'),
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load credit summary: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  // Get all clients with credits
  Future<List<Map<String, dynamic>>> getAllClientsWithCredits() async {
    try {
      var url = Uri.parse("$baseUrl/Crediclient.php?action=all_clients");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        return jsonResponse.cast<Map<String, dynamic>>();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load clients credits: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
    return [];
  }

  // Create manual adjustment
  Future<bool> createAdjustment({
    required int clientId,
    required double montant,
    String? notes,
    String? user,
  }) async {
    try {
      var adjustmentData = {
        'client_id': clientId,
        'montant': montant,
        'notes': notes ?? '',
        'user': user ?? '',
        'date_operation': DateTime.now().toString().split(' ')[0],
      };

      var url = Uri.parse("$baseUrl/Crediclient.php?action=adjustment");
      var response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(adjustmentData),
      );

      var responseData = json.decode(response.body);

      if (responseData['success'] == true) {
        Get.snackbar('Success', 'Adjustment created successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
        if (selectedClientId.value != null) {
          fetchCreditsByClient(selectedClientId.value!);
        }
        return true;
      } else {
        Get.snackbar('Error', responseData['error'] ?? 'Failed to create adjustment',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to create adjustment: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
  }

  // Filter credits by type
  void filterByType(String type) {
    filterType.value = type;
    if (type == 'all') {
      filteredList.assignAll(creditList);
    } else {
      filteredList.assignAll(
          creditList.where((c) => c.typeOperation == type).toList()
      );
    }
  }

  // Filter by date range
  void filterByDateRange(String start, String end) {
    startDate.value = start;
    endDate.value = end;
    if (selectedClientId.value != null) {
      fetchCreditsByClient(
        selectedClientId.value!,
        startDate: start,
        endDate: end,
        typeOperation: filterType.value != 'all' ? filterType.value : null,
      );
    }
  }

  // Search credits
  void searchCredits(String query) {
    searchText.value = query;
    if (query.isEmpty) {
      filteredList.assignAll(creditList);
    } else {
      filteredList.assignAll(creditList.where((c) {
        return (c.numeroFacture?.toLowerCase().contains(query.toLowerCase()) ?? false) ||
            c.reference.toLowerCase().contains(query.toLowerCase()) ||
            c.notes.toLowerCase().contains(query.toLowerCase());
      }).toList());
    }
  }

  // Reset filters
  void resetFilters() {
    filterType.value = 'all';
    startDate.value = '';
    endDate.value = '';
    searchText.value = '';
    if (selectedClientId.value != null) {
      fetchCreditsByClient(selectedClientId.value!);
    }
  }

  // Get statistics
  double getTotalByType(String type) {
    return creditList
        .where((c) => c.typeOperation == type)
        .fold(0.0, (sum, c) => sum + c.montant);
  }

  int getCountByType(String type) {
    return creditList.where((c) => c.typeOperation == type).length;
  }

  // Get formatted balance
  String getFormattedBalance() {
    return creditSummary.value.soldeActuel.toStringAsFixed(2);
  }

  // Check if client is over credit limit
  bool isOverCreditLimit(double creditLimit) {
    return creditSummary.value.soldeActuel > creditLimit;
  }
}