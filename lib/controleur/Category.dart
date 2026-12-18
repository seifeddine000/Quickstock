import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:quickcounts/Model/Category.dart';

class CategoryController extends GetxController {
  var categories = <Category>[].obs;            // All categories from backend
  var filteredCategories = <Category>[].obs;    // Filtered based on search
  var isLoading = false.obs;

  final name = ''.obs;
  final description = ''.obs;
  final selectedCategory = Rxn<Category>();
  final searchQuery = ''.obs;

  final String apiUrl = 'http://localhost/jam3iya/category.php';

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    debounce(searchQuery, (_) => filterCategories(), time: const Duration(milliseconds: 300));
  }

  /// Fetch all categories from the API
  Future<void> fetchCategories() async {
    isLoading.value = true;
    try {
      final response = await http.get(Uri.parse('$apiUrl?action=get'));
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        categories.value = data.map((e) => Category.fromJson(e)).toList();
        filterCategories(); // Update filtered view
      } else {
        Get.snackbar("❌ Error", "Failed to load categories: ${response.body}");
      }
    } catch (e) {
      Get.snackbar("⚠️ Error", "Failed to load categories");
    } finally {
      isLoading.value = false;
    }
  }

  /// Manually refresh categories
  Future<void> refreshCategories() async {
    await fetchCategories();
    Get.snackbar("🔄 Refreshed", "Categories list updated");
  }

  /// Filter categories based on the search query
  void filterCategories() {
    final query = searchQuery.value.toLowerCase();
    if (query.isEmpty) {
      filteredCategories.value = categories;
    } else {
      filteredCategories.value = categories.where((cat) =>
      cat.name.toLowerCase().contains(query) ||
          cat.description.toLowerCase().contains(query)
      ).toList();
    }
  }

  /// Add a new category
  Future<void> addCategory(String name, String description) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl?action=add'),
        body: {'name': name, 'description': description},
      );
      fetchCategories();
      handleResponse(response, "✅ Category added successfully");
    } catch (e) {
      Get.snackbar("❌ Error", "Failed to add category");
    }
  }

  /// Update existing category
  Future<void> updateCategory(Category category) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl?action=update'),
        body: {
          'id': category.id.toString(),
          'name': category.name,
          'description': category.description,
        },
      );
      handleResponse(response, "✏️ Category updated successfully");
    } catch (e) {
      Get.snackbar("❌ Error", "Failed to update category");
    }
  }

  /// Delete a category
  Future<void> deleteCategory(int id) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl?action=delete'),
        body: {'id': id.toString()},
      );
      handleResponse(response, "🗑️ Category deleted successfully");
    } catch (e) {
      Get.snackbar("❌ Error", "Failed to delete category");
    }
  }

  /// Common response handler
  void handleResponse(http.Response response, String successMessage) {
    if (response.statusCode == 200) {
      final result = json.decode(response.body);
      if (result['success'] == true || result == true) {
        fetchCategories();
        clearForm();
        Get.snackbar("✅ Success", successMessage);
      } else {
        Get.snackbar("❌ Error", result['message'] ?? "Operation failed");
      }
    } else {
      Get.snackbar("❌ Error", "Server error: ${response.statusCode}");
    }
  }

  /// Clear form fields
  void clearForm() {
    name.value = '';
    description.value = '';
    selectedCategory.value = null;
  }

  /// Set search query
  void setSearchQuery(String query) {
    searchQuery.value = query;
  }
}
