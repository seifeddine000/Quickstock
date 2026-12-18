import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/Model/Stock.dart';
import 'package:quickcounts/Model/Category.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';

class StockController extends GetxController {
  var stockItems = <StockItem>[].obs;
  var filteredStockItems = <StockItem>[].obs;
  var selectedItem = Rxn<StockItem>();
  var availabilityFilter = 'All'.obs;

  var totalStockValue = 0.0.obs;
  var remainingQuantity = 0.obs;
  var uniqueCodebarsWithEtatFalse = 0.obs;
  var totalProfit = 0.0.obs;
  var outOfStockCount = 0.obs;
  var selectedvaluer="".obs;

  final TextEditingController searchController = TextEditingController();
  final RxString searchType = 'name'.obs;
  final RxBool showInStock = true.obs;
  final RxBool showOutOfStock = true.obs;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController codebarController = TextEditingController();
  final TextEditingController refController = TextEditingController();
  final TextEditingController priceGController = TextEditingController();
  final TextEditingController priceTController = TextEditingController();
  final TextEditingController stockController = TextEditingController();
  final TextEditingController qtacController = TextEditingController();

  final String baseUrl = "http://localhost/jam3iya";
  final String stockEndpoint = "/stock.php";
  final String updateEndpoint = "/modproduit.php";
  final String deleteEndpoint = "/suppro.php";
  final String categoryEndpoint = "/category.php";

  // Category filter
  var categories = <Category>[].obs;

  // Selected category: '' means no filter ("All categories")
  var selectedCategory = ''.obs;

  @override
  void onInit() {
    super.onInit();
    init();
  }

  Future<void> init() async {
    await loadPreferences();
    await fetchCategories();
    await fetchStockData();
  }

  Future<void> loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    // Implement if needed
  }

  Future<void> fetchCategories() async {
    try {
      final response = await http.get(Uri.parse(baseUrl + categoryEndpoint));
      if (response.statusCode == 200) {
        final List<dynamic> categoryData = jsonDecode(response.body);

        categories.value = categoryData.map((e) => Category.fromJson(e)).toList();

        // If selectedCategory is not in categories, reset to ''
        if (!getCategoryNames().contains(selectedCategory.value)) {
          selectedCategory.value = '';
        }
      } else {
        Get.snackbar("Error", "Failed to load categories");
      }
    } catch (e) {
      Get.snackbar("Error", "Category fetch failed: $e");
    }
  }

  Future<void> fetchStockData() async {
    final response = await http.get(Uri.parse(baseUrl + stockEndpoint));
    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = jsonDecode(response.body);
      final List<dynamic> stockData = responseData['products_etat_false'];

      stockItems.assignAll(stockData.map((e) => StockItem.fromJson(e)).toList());
      applyFilters();

      totalProfit.value = double.tryParse(responseData['total_profit'].toString()) ?? 0.0;
      totalStockValue.value = double.tryParse(responseData['total_wholesale'].toString()) ?? 0.0;
      outOfStockCount.value = responseData['out_of_stock'] ?? 0;
      uniqueCodebarsWithEtatFalse.value = responseData['unique_codebars'] ?? 0;

      calculateStatistics();
    } else {
      Get.snackbar("Error", "Failed to fetch stock data");
    }
  }

  void calculateStatistics() {
    remainingQuantity.value = stockItems.fold(0, (sum, item) => sum + item.stock);
  }

  /// Return category names plus empty string representing 'All categories'
  List<String> getCategoryNames() {
    return [''] + categories.map((c) => c.name).toList();
  }

  void applyFilters() {
    final query = searchController.text.toLowerCase();
    final type = searchType.value;
    final category = selectedCategory.value;

    filteredStockItems.assignAll(stockItems.where((item) {
      bool matchesSearch = true;

      if (query.isNotEmpty) {
        switch (type) {
          case 'name':
            matchesSearch = item.nomproduit.toLowerCase().contains(query);
            break;
          case 'codebar':
            matchesSearch = item.codebar.toLowerCase().contains(query);
            break;
          case 'price':
            matchesSearch = item.prixt.toString().contains(query) || item.prixg.toString().contains(query);
            break;
          default:
            matchesSearch = true;
        }
      }

      bool matchesStock = (availabilityFilter.value == 'All') ||
          (availabilityFilter.value == 'Available' && item.stock > 0) ||
          (availabilityFilter.value == 'OutOfStock' && item.stock == 0);

      bool matchesCategory = category.isEmpty || item.Category.toLowerCase() == category.toLowerCase();

      return matchesSearch && matchesStock && matchesCategory;
    }).toList());
  }

  void setSelectedCategory(String categoryName) {
    // Only set if in categories or empty string
    if (categoryName.isEmpty || getCategoryNames().contains(categoryName)) {
      selectedCategory.value = categoryName;
      applyFilters();
    }
  }

  void setAvailabilityFilter(String filter) {
    availabilityFilter.value = filter;
    applyFilters();
  }

  void selectItemForEditing(StockItem item) {
    selectedItem(item);
    nameController.text = item.nomproduit;
    codebarController.text = item.codebar;
    refController.text = item.reference;
    priceGController.text = item.prixg.toString();
    priceTController.text = item.prixt.toString();
    stockController.text = item.stock.toString();
    qtacController.text = item.qtac.toString();
    selectedvaluer.value=item.Category;
  }

  Future<void> updateStockItem() async {
    final item = selectedItem.value;
    if (item == null) return;

    final response = await http.post(
      Uri.parse(baseUrl + updateEndpoint),
      body: jsonEncode({
        'id': item.id.toString(),
        'nomproduit': nameController.text,
        'codebar': codebarController.text,
        'Reference': refController.text,
        'prixg': priceGController.text,
        'prixt': priceTController.text,
        'stock': stockController.text,
        'qtac': qtacController.text,
        "prixbene":double.parse(priceTController.text)-double.parse(priceGController.text),
        "Category":selectedvaluer.value,
      }),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      await fetchStockData();
      clearForm();
      Get.snackbar("Success", "Stock item updated");
    } else {
      Get.snackbar("Error", "Failed to update item");
    }
  }

  Future<void> deleteStockItem(String id) async {
    final response = await http.post(
      Uri.parse(baseUrl + deleteEndpoint),
      body: jsonEncode({'id': id}),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      await fetchStockData();
      Get.snackbar("Deleted", "Stock item deleted");
    } else {
      Get.snackbar("Error", "Failed to delete item");
    }
  }

  void clearForm() {
    nameController.clear();
    codebarController.clear();
    refController.clear();
    priceGController.clear();
    priceTController.clear();
    stockController.clear();
    qtacController.clear();
    selectedItem.value = null;
  }

  Future<void> exportToCSV() async {
    List<List<dynamic>> rows = [
      ["ID", "Nom Produit", "Codebar", "PrixG", "PrixT", "Stock", "QTAC"]
    ];
    for (var item in filteredStockItems) {
      rows.add([
        item.id,
        item.nomproduit,
        item.codebar,
        item.prixg,
        item.prixt,
        item.stock,
        item.qtac
      ]);
    }

    String csv = const ListToCsvConverter().convert(rows);
    final directory = await getApplicationDocumentsDirectory();
    final path = '${directory.path}/stock_export.csv';
    final file = File(path);
    await file.writeAsString(csv);
    Get.snackbar("Exported", "CSV exported to $path");
  }

  void filterByName(String query) {
    final lowerQuery = query.toLowerCase();

    filteredStockItems.value = stockItems.where((item) {
      return item.nomproduit.toLowerCase().contains(lowerQuery) ||
          item.codebar.toLowerCase().contains(lowerQuery) ||
          item.prixg.toString().contains(lowerQuery) ||
          item.prixt.toString().contains(lowerQuery);
    }).toList();

    filteredStockItems.refresh();
  }
}
