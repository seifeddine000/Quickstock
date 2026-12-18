// controllers/client_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/Model/clientModel.dart';
import 'dart:convert';

class ClientController extends GetxController {
  var isLoading = true.obs;
  var clientList = <Client>[].obs;
  var filteredList = <Client>[].obs;
  var selectedClient = Rxn<Client>();

  var searchText = ''.obs;
  var filterType = 'all'.obs; // 'all', 'with_credit', 'over_limit'

  final String baseUrl = "http://localhost/jam3iya";

  @override
  void onInit() {
    super.onInit();
    fetchClients();
  }

  // Fetch all clients with summary
  Future<void> fetchClients() async {
    try {
      isLoading(true);
      var url = Uri.parse("$baseUrl/clientAPi.php?action=summary");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        clientList.assignAll(
            jsonResponse.map((data) => Client.fromJson(data)).toList()
        );
        applyFilters();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load clients: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading(false);
    }
  }

  // Get single client detail with factures and credits
  Future<Client?> getClientDetail(int clientId) async {
    try {
      var url = Uri.parse("$baseUrl/clientAPi.php?action=detail&id=$clientId");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var jsonResponse = json.decode(response.body);
        return Client.fromJson(jsonResponse);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load client detail: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
    return null;
  }

  // Search clients
  Future<void> searchClients(String query) async {
    if (query.isEmpty) {
      filteredList.assignAll(clientList);
      return;
    }

    searchText.value = query;

    try {
      var url = Uri.parse("$baseUrl/clientAPi.php?action=search&query=$query");
      var response = await http.get(url);

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        filteredList.assignAll(
            jsonResponse.map((data) => Client.fromJson(data)).toList()
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to search clients: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  // Create new client
  Future<bool> createClient(Map<String, dynamic> clientData) async {
    try {
      var url = Uri.parse("$baseUrl/clientAPi.php?action=create");
      var response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(clientData),
      );

      var responseData = json.decode(response.body);

      if (responseData['success'] == true) {
        Get.snackbar('Success', 'Client created successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
        fetchClients();
        return true;
      } else {
        Get.snackbar('Error', responseData['error'] ?? 'Failed to create client',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to create client: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
  }

  // Update client
  Future<bool> updateClient(int clientId, Map<String, dynamic> clientData) async {
    try {
      var url = Uri.parse("$baseUrl/clientAPi.php?action=update&id=$clientId");
      var response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(clientData),
      );

      var responseData = json.decode(response.body);

      if (responseData['success'] == true) {
        Get.snackbar('Success', 'Client updated successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
        fetchClients();
        return true;
      } else {
        Get.snackbar('Error', responseData['error'] ?? 'Failed to update client',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to update client: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
  }

  // Delete client
  Future<bool> deleteClient(int clientId) async {
    try {
      var url = Uri.parse("$baseUrl/clientAPi.php?action=delete&id=$clientId");
      var response = await http.delete(url);

      var responseData = json.decode(response.body);

      if (responseData['success'] == true) {
        Get.snackbar('Success', 'Client deleted successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
        fetchClients();
        return true;
      } else {
        Get.snackbar('Error', responseData['error'] ?? 'Failed to delete client',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete client: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
  }

  // Filter clients
  void applyFilters() {
    switch (filterType.value) {
      case 'with_credit':
        filteredList.assignAll(
            clientList.where((c) =>
            c.creditActuel != null && c.creditActuel! > 0
            ).toList()
        );
        break;
      case 'over_limit':
        filteredList.assignAll(
            clientList.where((c) => c.isOverCreditLimit).toList()
        );
        break;
      default:
        filteredList.assignAll(clientList);
    }
  }

  void setFilterType(String type) {
    filterType.value = type;
    applyFilters();
  }

  // Select client
  void selectClient(Client client) {
    selectedClient.value = client;
  }

  void clearSelection() {
    selectedClient.value = null;
  }

  // Get total stats
  double get totalCredit {
    return clientList.fold(0.0, (sum, client) =>
    sum + (client?.creditActuel ?? 0)
    );
  }

  int get clientsWithCredit {
    return clientList.where((c) =>
    c.creditActuel != null && c.creditActuel! > 0
    ).length;
  }

  int get clientsOverLimit {
    return clientList.where((c) => c.isOverCreditLimit).length;
  }
}