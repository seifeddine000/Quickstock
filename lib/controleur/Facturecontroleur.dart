// controllers/facture_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:quickcounts/Model/Factureclien.dart';
import 'package:quickcounts/Model/product.dart';


class FactureController extends GetxController {
  var isLoading = true.obs;
  var factureList = <Facture>[].obs;
  var filteredList = <Facture>[].obs;
  var currentFacture = Rxn<Facture>();

  // Cart for creating new facture
  var cartItems = <ProductModel>[].obs;
  var selectedClient = Rxn<int>();
  var currentUser = ''.obs;

  var searchText = ''.obs;
  var filterStatut = 'all'.obs;
  var startDate = ''.obs;
  var endDate = ''.obs;

  final String baseUrl = "http://localhost/jam3iya";

  @override
  void onInit() {
    super.onInit();
    fetchFactures();
  }

  // Fetch all factures
  Future<void> fetchFactures({
    int? clientId,
    String? startDate,
    String? endDate,
    String? statut,
  }) async {
    try {
      isLoading(true);

      var url = "$baseUrl/Facturea.php?action=list";
      if (clientId != null) url += "&client_id=$clientId";
      if (startDate != null && endDate != null) {
        url += "&start_date=$startDate&end_date=$endDate";
      }
      if (statut != null && statut != 'all') url += "&statut=$statut";

      var response = await http.get(Uri.parse(url));

      print("fetchFactures status: ${response.statusCode}");
      print("fetchFactures body: '${response.body}'");

      if (response.statusCode == 200) {
        if (response.body.isEmpty) {
          factureList.assignAll([]);
          filteredList.assignAll([]);
          return;
        }
        List jsonResponse = json.decode(response.body);
        factureList.assignAll(
            jsonResponse.map((data) => Facture.fromJson(data)).toList()
        );
        filteredList.assignAll(factureList);
      }
    } catch (e) {
      print("fetchFactures error: $e");
      Get.snackbar('Error', 'Failed to load factures: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading(false);
    }
  }

  // Get facture detail with items
  Future<Facture?> getFactureDetail(int factureId) async {
    try {
      var url = Uri.parse("$baseUrl/Facturea.php?action=detail&id=$factureId");
      var response = await http.get(url);

      print("getFactureDetail status: ${response.statusCode}");
      print("getFactureDetail body: '${response.body}'");

      if (response.statusCode == 200) {
        if (response.body.isEmpty) return null;
        var jsonResponse = json.decode(response.body);
        return Facture.fromJson(jsonResponse);
      }
    } catch (e) {
      print("getFactureDetail error: $e");
      Get.snackbar('Error', 'Failed to load facture detail: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
    return null;
  }

  // Get factures by client
  Future<void> getFacturesByClient(int clientId) async {
    try {
      isLoading(true);
      var url = Uri.parse("$baseUrl/Facturea.php?action=by_client&client_id=$clientId");
      var response = await http.get(url);

      print("getFacturesByClient status: ${response.statusCode}");
      print("getFacturesByClient body: '${response.body}'");

      if (response.statusCode == 200) {
        if (response.body.isEmpty) {
          factureList.assignAll([]);
          filteredList.assignAll([]);
          return;
        }
        List jsonResponse = json.decode(response.body);
        factureList.assignAll(
            jsonResponse.map((data) => Facture.fromJson(data)).toList()
        );
        filteredList.assignAll(factureList);
      }
    } catch (e) {
      print("getFacturesByClient error: $e");
      Get.snackbar('Error', 'Failed to load client factures: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading(false);
    }
  }

  // Get unpaid factures
  Future<void> getUnpaidFactures() async {
    try {
      isLoading(true);
      var url = Uri.parse("$baseUrl/Facturea.php?action=unpaid");
      var response = await http.get(url);

      print("getUnpaidFactures status: ${response.statusCode}");
      print("getUnpaidFactures body: '${response.body}'");

      if (response.statusCode == 200) {
        if (response.body.isEmpty) {
          factureList.assignAll([]);
          filteredList.assignAll([]);
          return;
        }
        List jsonResponse = json.decode(response.body);
        factureList.assignAll(
            jsonResponse.map((data) => Facture.fromJson(data)).toList()
        );
        filteredList.assignAll(factureList);
      }
    } catch (e) {
      print("getUnpaidFactures error: $e");
      Get.snackbar('Error', 'Failed to load unpaid factures: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
    } finally {
      isLoading(false);
    }
  }

  // Create new facture from cart
  Future<bool> createFacture({
    required int clientId,
    double montantPaye = 0,
    String? notes,
  }) async {
    if (cartItems.isEmpty) {
      Get.snackbar('Error', 'Cart is empty',
          backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }

    try {
      isLoading(true);

      List<Map<String, dynamic>> items = cartItems.map((product) {
        double prixUnitaire = product.isBoxMode && product.hasBox
            ? product.unitPriceFromBox
            : product.prixt;
        double prixGros = product.prixg;
        double prixTotal = prixUnitaire * product.qt;
        double benefice = (prixUnitaire - prixGros) * product.qt;

        return {
          'produit_id': product.id,
          'nomproduit': product.nomproduit,
          'codebar': product.codebar,
          'quantite': product.qt,
          'prix_unitaire': prixUnitaire,
          'prix_gros': prixGros,
          'prix_total': prixTotal,
          'benefice': benefice,
        };
      }).toList();

      var factureData = {
        'client_id': clientId,
        'date_facture': DateTime.now().toString().split(' ')[0],
        'timeid': DateTime.now().millisecondsSinceEpoch.toString(),
        'montant_paye': montantPaye,
        'user': currentUser.value,
        'notes': notes ?? '',
        'items': items,
      };

      var url = Uri.parse("$baseUrl/Facturea.php?action=create");
      var response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(factureData),
      );

      print("createFacture status: ${response.statusCode}");
      print("createFacture body: '${response.body}'");

      if (response.body.isEmpty) {
        Get.snackbar('Error', 'Empty response from server',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }

      var responseData = json.decode(response.body);

      if (responseData['success'] == true) {
        Get.snackbar('Success',
            'Facture ${responseData['numero_facture']} created successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
        clearCart();
        fetchFactures();
        return true;
      } else {
        Get.snackbar('Error', responseData['error'] ?? 'Failed to create facture',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }
    } catch (e) {
      print("createFacture error: $e");
      Get.snackbar('Error', 'Failed to create facture: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    } finally {
      isLoading(false);
    }
  }

  // Add payment to facture
  Future<bool> addPayment({
    required int factureId,
    required double montant,
    String modePaiement = 'especes',
    String? reference,
    String? notes,
  }) async {
    try {
      var paymentData = {
        'facture_id': factureId,
        'montant': montant,
        'mode_paiement': modePaiement,
        'reference': reference ?? '',
        'notes': notes ?? '',
        'user': currentUser.value,
        'date_operation': DateTime.now().toString().split(' ')[0],
      };

      var url = Uri.parse("$baseUrl/Facturea.php?action=add_payment");
      var response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(paymentData),
      );

      print("addPayment status: ${response.statusCode}");
      print("addPayment body: '${response.body}'");

      if (response.body.isEmpty) {
        Get.snackbar('Error', 'Empty response from server',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }

      var responseData = json.decode(response.body);

      if (responseData['success'] == true) {
        Get.snackbar('Success', 'Payment added successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
        fetchFactures();
        return true;
      } else {
        Get.snackbar('Error', responseData['error'] ?? 'Failed to add payment',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }
    } catch (e) {
      print("addPayment error: $e");
      Get.snackbar('Error', 'Failed to add payment: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
  }

  // Delete facture
  Future<bool> deleteFacture(int factureId) async {
    try {
      var url = Uri.parse("$baseUrl/Facturea.php?action=delete&id=$factureId");
      var response = await http.delete(url);

      print("deleteFacture status: ${response.statusCode}");
      print("deleteFacture body: '${response.body}'");

      if (response.body.isEmpty) {
        Get.snackbar('Error', 'Empty response from server',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }

      var responseData = json.decode(response.body);

      if (responseData['success'] == true) {
        Get.snackbar('Success', 'Facture deleted successfully',
            backgroundColor: Colors.green, colorText: Colors.white);
        fetchFactures();
        return true;
      } else {
        Get.snackbar('Error', responseData['error'] ?? 'Failed to delete facture',
            backgroundColor: Colors.red, colorText: Colors.white);
        return false;
      }
    } catch (e) {
      print("deleteFacture error: $e");
      Get.snackbar('Error', 'Failed to delete facture: $e',
          backgroundColor: Colors.red, colorText: Colors.white);
      return false;
    }
  }

  // Cart management
  void addToCart(ProductModel product) {
    var existingIndex = cartItems.indexWhere((p) => p.id == product.id);
    if (existingIndex != -1) {
      cartItems[existingIndex].qt += product.qt;
    } else {
      cartItems.add(product);
    }
    Get.snackbar('Added', '${product.nomproduit} added to cart',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 1));
  }

  void removeFromCart(int index) {
    cartItems.removeAt(index);
  }

  void updateCartItemQuantity(int index, int newQuantity) {
    if (newQuantity > 0) {
      cartItems[index].qt = newQuantity;
    } else {
      removeFromCart(index);
    }
  }

  void clearCart() {
    cartItems.clear();
    selectedClient.value = null;
  }

  // Calculate cart totals
  double get cartTotal {
    return cartItems.fold(0.0, (sum, item) {
      double price = item.isBoxMode && item.hasBox
          ? item.unitPriceFromBox
          : item.prixt;
      return sum + (price * item.qt);
    });
  }

  double get cartBenefit {
    return cartItems.fold(0.0, (sum, item) {
      double price = item.isBoxMode && item.hasBox
          ? item.unitPriceFromBox
          : item.prixt;
      return sum + ((price - item.prixg) * item.qt);
    });
  }

  int get cartItemCount {
    return cartItems.fold(0, (sum, item) => sum + item.qt);
  }

  // Filter factures
  void filterByStatut(String statut) {
    filterStatut.value = statut;
    if (statut == 'all') {
      filteredList.assignAll(factureList);
    } else {
      filteredList.assignAll(
          factureList.where((f) => f.statut == statut).toList()
      );
    }
  }

  void searchFactures(String query) {
    searchText.value = query;
    if (query.isEmpty) {
      filteredList.assignAll(factureList);
    } else {
      filteredList.assignAll(factureList.where((f) {
        return f.numeroFacture.toLowerCase().contains(query.toLowerCase()) ||
            f.clientNom.toLowerCase().contains(query.toLowerCase());
      }).toList());
    }
  }

  // Get stats
  double get totalFacturesAmount {
    return factureList.fold(0.0, (sum, f) => sum + f.montantTotal);
  }

  double get totalPaidAmount {
    return factureList.fold(0.0, (sum, f) => sum + f.montantPaye);
  }

  double get totalUnpaidAmount {
    return factureList.fold(0.0, (sum, f) => sum + f.montantRestant);
  }

  int get unpaidFacturesCount {
    return factureList.where((f) => f.isUnpaid || f.isPartiallyPaid).length;
  }
}