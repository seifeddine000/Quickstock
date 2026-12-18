import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/Model/historique.dart';


class HistoriqueController extends GetxController {
  var historiqueList = <HistoriqueModel>[].obs;
  var filteredList = <HistoriqueModel>[].obs;
  var isLoading = false.obs;

  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHistorique();
    debounce(searchQuery, (_) => applyFilter(), time: Duration(milliseconds: 300));
  }

  Future<void> fetchHistorique() async {
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse('http://localhost/jam3iya/historoque.php'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'success') {
          historiqueList.value = List<HistoriqueModel>.from(
            data['data'].map((item) => HistoriqueModel.fromJson(item)),
          );
          applyFilter();
        }
      } else {
        Get.snackbar("Erreur", "Impossible de charger les données.");
      }
    } catch (e) {
      Get.snackbar("Erreur", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void applyFilter() {
    final query = searchQuery.value.toLowerCase();
    if (query.isEmpty) {
      filteredList.value = historiqueList;
    } else {
      filteredList.value = historiqueList.where((item) {
        return item.nom.toLowerCase().contains(query) ||
            item.prenom.toLowerCase().contains(query) ||
            item.card.contains(query);
      }).toList();
    }
  }
}
