import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:quickcounts/Model/Fournisseur.dart';

class FournisseurController extends GetxController {
  var fournisseurs = <Fournisseur>[].obs;
  var allFournisseurs = <Fournisseur>[];
  var isLoading = false.obs;

  final String baseUrl = "http://localhost/jam3iya"; // Change to your IP or domain

  Future<void> fetchFournisseurs() async {
    isLoading.value = true;
    try {
      final response = await http.get(Uri.parse("http://localhost/jam3iya/get_fournisseurs.php"));
      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        allFournisseurs = data.map((e) => Fournisseur.fromJson(e)).toList();
        fournisseurs.value = allFournisseurs;
      } else {
        print("Error: ${response.body}");
      }
    } catch (e) {
      print("Exception in fetchFournisseurs: $e");
    }
    isLoading.value = false;
  }

  void searchSuppliers(String query) {
    fournisseurs.value = allFournisseurs.where((f) =>
    f.nom.toLowerCase().contains(query.toLowerCase()) ||
        f.telephone.contains(query)
    ).toList();
  }

  Future<void> exportToCSV() async {
    List<List<String>> rows = [
      ['ID', 'Name', 'Phone', 'Address', 'Total Purchases'],
      ...fournisseurs.map((f) => [
        f.id.toString(),
        f.nom,
        f.telephone,
        f.adresse,
        f.totalPurchases.toString()
      ]),
    ];
    String csv = const ListToCsvConverter().convert(rows);
    final dir = await getExternalStorageDirectory();
    final file = File("${dir!.path}/fournisseurs.csv");
    await file.writeAsString(csv);
  }

  Future<void> exportToPDF() async {
    final pdf = pw.Document();
    pdf.addPage(pw.Page(
      build: (context) => pw.Table.fromTextArray(
        headers: ['ID', 'Name', 'Phone', 'Address', 'Total'],
        data: fournisseurs.map((f) => [
          f.id.toString(),
          f.nom,
          f.telephone,
          f.adresse,
          f.totalPurchases.toString()
        ]).toList(),
      ),
    ));
    await Printing.layoutPdf(onLayout: (format) => pdf.save());
  }

  Future<void> addFournisseur(String nom, String telephone, String adresse) async {
    try {
      final response = await http.post(
        Uri.parse("http://localhost/jam3iya/add_fournisseur.php"),
        body: {
          'nom': nom,
          'telephone': telephone,
          'adresse': adresse,
        },
      );
      if (response.statusCode == 200) {
        await fetchFournisseurs();
        print("Error adding fournisseur: ${response.body}");
      } else {
        print("Error adding fournisseur: ${response.body}");
      }
    } catch (e) {
      print("Exception in addFournisseur: $e");
    }
  }

  Future<void> updateFournisseur(int id, String nom, String telephone, String adresse) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/update_fournisseur.php"),
        body: {
          'id': id.toString(),
          'nom': nom,
          'telephone': telephone,
          'adresse': adresse,
        },
      );
      if (response.statusCode == 200) {
        await fetchFournisseurs();
      } else {
        print("Error updating fournisseur: ${response.body}");
      }
    } catch (e) {
      print("Exception in updateFournisseur: $e");
    }
  }

  Future<void> deleteFournisseur(int id) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/delete_fournisseur.php"),
        body: {
          'id': id.toString(),
        },
      );
      if (response.statusCode == 200) {
        await fetchFournisseurs();
      } else {
        print("Error deleting fournisseur: ${response.body}");
      }
    } catch (e) {
      print("Exception in deleteFournisseur: $e");
    }
  }
}
