import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/Model/creditmodel.dart';


class CreditController extends GetxController {
  var credits = <Credit>[].obs;
  var isLoading = false.obs;
  var totalCredit = 0.0.obs;
  var totalPaid = 0.0.obs;
  var searchText = ''.obs;

  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchCredits();
  }

  Future<void> fetchCredits() async {
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse("http://localhost/jam3iya/credit.php"));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'success') {
          final List<dynamic> creditData = data['data'];
          credits.value = creditData.map((e) => Credit.fromJson(e)).toList();

          totalCredit.value = (data['totalCredit'] ?? 0).toDouble();
          totalPaid.value = (data['totalPaid'] ?? 0).toDouble();
        }
      }
    } catch (e) {
      print("Error fetching credits: $e");
    } finally {
      isLoading.value = false;
    }
  }
  Future<bool> deleteCredit(int id) async {
    try {
      final response = await http.post(
        Uri.parse("http://localhost/jam3iya/delete_cridi.php"),
        body: {"id": id.toString()},
      );

      final data = json.decode(response.body);
      if (data['status'] == 'success') {
        fetchCredits();
        return true;
      }
    } catch (e) {
      print("Delete error: $e");
    }
    return false;
  }

  void filterCredits(String query) {
    searchText.value = query.toLowerCase();
  }

  List<Credit> get filteredCredits {
    if (searchText.value.isEmpty) return credits;

    return credits.where((credit) {
      return credit.nom.toLowerCase().contains(searchText.value) ||
          credit.date.contains(searchText.value);
    }).toList();
  }

  Future<void> updateCreditAmount(int id, double newPaid,paid) async {
    print("this is id $id");
    print("this is paid $newPaid");
    try {
      final response = await http.post(
        Uri.parse("http://localhost/jam3iya/update_cridi.php"),
        body: {
          "id": id.toString(),
          "amountPaid": newPaid.toString(),
          "oldpayment": paid.toString(),
        },
      );

      final data = json.decode(response.body);
      if (data['status'] == 'success') {
        fetchCredits(); // Refresh the credit list
        Get.snackbar("Success", "Credit updated");
      } else {
        Get.snackbar("Error", data['message'] ?? "Failed to update credit");
      }
    } catch (e) {
      print("Error updating credit: $e");
      Get.snackbar("Error", "Something went wrong");
    }
  }


}
