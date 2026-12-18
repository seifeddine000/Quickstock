import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:quickcounts/Model/Vente.dart';

class VenteController extends GetxController {
  var isLoading = true.obs;
  var venteList = <Vente>[].obs;
  var filteredList = <Vente>[].obs;
  var venteSummary = VenteSummary(
    prixtotal: 0,
    prixgros: 0,
    prixbene: 0,
    prixgros2: 0,
    prixbene2: 0,
    all: 0,
    verssement: 0,
    retour: 0,
    topProduct: '',
    topProductCount: 0,
  ).obs;
  var currentPage = 0.obs;
  var rowsPerPage = 10.obs;

  var searchText = ''.obs;
  var selectedDate = ''.obs;
  var selectedFilter = 'nomproduit'.obs;
  var filterType = 'all'.obs; // 'all', 'date', 'month', 'year', 'range'

  // NEW: For date range filtering
  var startDate = ''.obs;
  var endDate = ''.obs;

  final List<String> filterOptions = [
    'nomproduit',
    'codebar',
    'date',
    'prixt',
    'user',
    'categorie'
  ];

  @override
  void onInit() {
    super.onInit();
    venteList.clear();
    filteredList.clear();
    fetchVenteData();
    loadSharedPreferences();
  }

  Future<void> fetchVenteData({String? filter, String? start, String? end}) async {
    try {
      isLoading(true);
      var url = Uri.parse("http://localhost/jam3iya/venteh.php");

      // Build query parameters
      Map<String, String> queryParams = {};

      if (filter != null) {
        queryParams['filter'] = filter;
      }

      // NEW: Add start and end date for range filtering
      if (start != null && end != null) {
        queryParams['start_date'] = start;
        queryParams['end_date'] = end;
      }

      if (queryParams.isNotEmpty) {
        url = url.replace(queryParameters: queryParams);
      }

      var response = await http.get(url);

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        venteList.assignAll(jsonResponse.map((data) => Vente.fromJson(data)).toList());
        filteredList.assignAll(venteList);
        calculateSummary();
        calculateTopProduct();
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to load data: $e');
      print("this is error ${e}");
    } finally {
      isLoading(false);
    }
  }

  Future<void> loadSharedPreferences() async {
    // Load your shared preferences here
    update();
  }

  // NEW: Filter by date range
  void filterByDateRange(String start, String end) {
    startDate.value = start;
    endDate.value = end;
    filterType.value = 'range';

    fetchVenteData(start: start, end: end);
  }

  // NEW: Filter by specific month (e.g., "2025-07")
  void filterByMonth(String month) {
    selectedDate.value = month;
    filterType.value = 'month';

    fetchVenteData(filter: month);
  }

  void filterByDate(String date) {
    selectedDate.value = date;

    // Determine filter type based on input format
    if (date.contains('-') && date.length == 10) {
      filterType.value = 'date'; // YYYY-MM-DD
      fetchVenteData(filter: date);
    } else if (date.contains('-') && date.length == 7) {
      filterType.value = 'month'; // YYYY-MM
      fetchVenteData(filter: date);
    } else if (date.length == 4) {
      filterType.value = 'year'; // YYYY
      fetchVenteData(filter: date);
    } else if (date == 'today') {
      filterType.value = 'date';
      fetchVenteData(filter: 'today');
    } else if (date == 'current_month') {
      filterType.value = 'month';
      fetchVenteData(filter: 'current_month');
    } else if (date == 'current_year') {
      filterType.value = 'year';
      fetchVenteData(filter: 'current_year');
    } else {
      // Default to all data if format not recognized
      filterType.value = 'all';
      fetchVenteData();
    }
  }

  // NEW: Reset filters to show all data
  void resetFilters() {
    selectedDate.value = '';
    startDate.value = '';
    endDate.value = '';
    filterType.value = 'all';
    searchText.value = '';

    fetchVenteData();
  }

  void filterList(String query) {
    searchText.value = query;
    if (query.isEmpty) {
      filteredList.assignAll(venteList);
    } else {
      filteredList.assignAll(venteList.where((vente) {
        switch (selectedFilter.value) {
          case 'nomproduit':
            return vente.nomproduit.toLowerCase().contains(query.toLowerCase());
          case 'codebar':
            return vente.codebar.toLowerCase().contains(query.toLowerCase());
          case 'date':
            return vente.date.toLowerCase().contains(query.toLowerCase());
          case 'prixt':
            return vente.prixt.toString().contains(query);
          case 'user':
            return vente.user.toLowerCase().contains(query.toLowerCase());
          case 'categorie':
            return false;
          default:
            return false;
        }
      }).toList());
    }
    calculateSummary();
  }

  Future<void> deleteSale(int saleId, int quantity, String codebar) async {
    isLoading.value = true;

    final url = 'http://localhost/jam3iya/delet_vente.php';

    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          'id': saleId.toString(),
          'quantity': quantity.toString(),
          'codebar': codebar
        },
      );

      final responseData = json.decode(response.body);

      if (responseData['status'] == 'success') {
        // 🔥 Remove the deleted item from both venteList and filteredList
        venteList.removeWhere((item) => item.id == saleId);
        filteredList.removeWhere((item) => item.id == saleId);

        calculateSummary();
        calculateTopProduct();

        Get.snackbar('Success', 'Sale deleted and stock updated successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
      } else {
        Get.snackbar('Error', responseData['message'],
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    } catch (error) {
      Get.snackbar('Error', 'Failed to delete sale and update stock',
          backgroundColor: Colors.red, colorText: Colors.white);
    }

    isLoading.value = false;
  }

  void calculateSummary() {
    double total = 0;
    double gros = 0;
    double bene = 0;
    double gros2 = 0;
    double bene2 = 0;
    double vers = 0;
    double ret = 0;

    for (var vente in filteredList) {
      if (vente.verssement <= 0 && vente.cridi <= 0) {
        total += vente.prixt * vente.qt;
      } else {
        total += vente.verssement;
      }

      if (vente.retour > 0) {
        total -= vente.retour;
        bene -= vente.prixbene;
      }

      ret += vente.retour;

      if (vente.retour <= 0) {
        bene += vente.prixbene * vente.qt;
        bene2 += vente.prixbene2 * vente.qt;
        gros += vente.prixg * vente.qt;
        gros2 += vente.prixg2 * vente.qt;
        vers += vente.verssement;
      }
    }
    print("this total ${total}");
    print("this total ${gros + bene}");
    print("this gros ${gros}");
    print("this bene ${bene}");

    venteSummary.update((val) {
      if (val != null) {
        val.prixtotal = total;
        val.prixbene = bene;
        val.prixbene2 = bene2;
        val.prixgros = gros;
        val.prixgros2 = gros2;
        val.verssement = vers;
        val.retour = ret;
      }
    });
  }

  void calculateTopProduct() {
    if (filteredList.isEmpty) return;

    Map<String, int> productCounts = {};
    for (var vente in filteredList) {
      productCounts.update(
          vente.nomproduit,
              (value) => value + vente.qt,
          ifAbsent: () => vente.qt
      );
    }

    var topEntry = productCounts.entries.reduce((a, b) => a.value > b.value ? a : b);

    venteSummary.update((val) {
      if (val != null) {
        val.topProduct = topEntry.key;
        val.topProductCount = topEntry.value;
      }
    });
  }

  Future<void> deleteVente(String id) async {
    try {
      var response = await http.post(
        Uri.parse("http://localhost/jam3iya/supvente.php"),
        body: {"nom": id},
      );
      if (response.statusCode == 200) {
        fetchVenteData(filter: selectedDate.value.isNotEmpty ? selectedDate.value : null);
        Get.snackbar('Success', 'Vente deleted successfully');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete vente: $e');
    }
  }

  Future<void> editVente(Vente vente) async {
    try {
      var response = await http.post(
        Uri.parse("http://localhost/jam3iya/vente.php"),
        body: {
          "id": vente.id.toString(),
          "prixg": vente.prixg.toString(),
          "prixt": vente.prixt.toString(),
          "priixbini": (vente.prixt - vente.prixg).toString(),
          "stock": vente.qt.toString(),
          "retour": vente.retour.toString(),
        },
      );
      if (response.statusCode == 200) {
        fetchVenteData(filter: selectedDate.value.isNotEmpty ? selectedDate.value : null);
        Get.snackbar('Success', 'Vente updated successfully');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to update vente: $e');
    }
  }

  // Helper method to get current filter description
  String get currentFilterDescription {
    switch (filterType.value) {
      case 'date':
        return 'Showing data for date: ${selectedDate.value}';
      case 'month':
        return 'Showing data for month: ${selectedDate.value}';
      case 'year':
        return 'Showing data for year: ${selectedDate.value}';
      case 'range':
        return 'Showing data from ${startDate.value} to ${endDate.value}';
      case 'today':
        return "Showing today's data";
      case 'current_month':
        return "Showing current month's data";
      case 'current_year':
        return "Showing current year's data";
      default:
        return 'Showing all data';
    }
  }

  // Add these to your VenteController
  var sortColumnIndex = 0.obs;
  var sortAscending = true.obs;

  void sortDataTable(int columnIndex, bool ascending) {
    sortColumnIndex.value = columnIndex;
    sortAscending.value = ascending;

    filteredList.sort((a, b) {
      int compareResult;
      switch (columnIndex) {
        case 0: // ID
          compareResult = a.id.compareTo(b.id);
          break;
        case 1: // Product
          compareResult = a.nomproduit.compareTo(b.nomproduit);
          break;
        case 2: // Date
          compareResult = a.date.compareTo(b.date);
          break;
        case 4: // Quantity
          compareResult = a.qt.compareTo(b.qt);
          break;
        case 5: // Unit Price
          compareResult = a.prixt.compareTo(b.prixt);
          break;
        case 6: // Total
          compareResult = (a.prixt * a.qt).compareTo(b.prixt * b.qt);
          break;
        case 8: // Profit
          compareResult = a.prixbene.compareTo(b.prixbene);
          break;
        default:
          compareResult = 0;
      }
      return ascending ? compareResult : -compareResult;
    });
  }
}