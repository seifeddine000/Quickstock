import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:convert';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:quickcounts/Model/clientModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Model/product.dart';

class ProductController extends GetxController {
  RxList<ProductModel> products = <ProductModel>[].obs;
  RxDouble totalPrice = 0.0.obs;
  RxDouble cridi = 0.0.obs;

  final TextEditingController clientController = TextEditingController();
  final TextEditingController payeController = TextEditingController();

  final String apiUrl = 'http://localhost/jam3iya/getproduct.php';
  Rx<FocusNode> barcodeFocusNode = FocusNode().obs;

  // ===== CLIENT SELECTION =====
  RxList<Client> clientsList = <Client>[].obs;
  Rx<Client?> selectedClient = Rx<Client?>(null);
  RxBool isLoadingClients = false.obs;
  final TextEditingController clientSearchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    downloadSqlBackup();
    fetchAllClients(); // Load clients on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      barcodeFocusNode.value.requestFocus();
    });
  }

  @override
  void onClose() {
    barcodeFocusNode.value.dispose();
    clientSearchController.dispose();
    super.onClose();
  }

  // =====================================================
  // FETCH ALL CLIENTS
  // =====================================================
  Future<void> fetchAllClients() async {
    try {
      isLoadingClients.value = true;
      final response = await http.get(
        Uri.parse('http://localhost/jam3iya/clientAPi.php?action=list'),
      );

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        clientsList.value = jsonResponse
            .map((data) => Client.fromJson(data))
            .toList();
      }
    } catch (e) {
      print("Error fetching clients: $e");
    } finally {
      isLoadingClients.value = false;
    }
  }

  // =====================================================
  // SEARCH CLIENTS
  // =====================================================
  Future<void> searchClients(String query) async {
    if (query.isEmpty) {
      await fetchAllClients();
      return;
    }

    try {
      isLoadingClients.value = true;
      final response = await http.get(
        Uri.parse('http://localhost/jam3iya/clientAPi.php?action=search&query=$query'),
      );

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        clientsList.value = jsonResponse
            .map((data) => Client.fromJson(data))
            .toList();
      }
    } catch (e) {
      print("Error searching clients: $e");
    } finally {
      isLoadingClients.value = false;
    }
  }

  // =====================================================
  // SELECT CLIENT
  // =====================================================
  void selectClient(Client client) {
    selectedClient.value = client;
    clientController.text = client.fullName;
    clientSearchController.clear();
  }

  // =====================================================
  // CLEAR CLIENT SELECTION
  // =====================================================
  void clearClientSelection() {
    selectedClient.value = null;
    clientController.clear();
  }

  // =====================================================
  // SHOW CLIENT SELECTION DIALOG
  // =====================================================
  Future<void> showClientSelectionDialog(BuildContext context) async {
    await fetchAllClients();

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 600,
          height: 700,
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Sélectionner un Client',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Search Bar
              TextField(
                controller: clientSearchController,
                onChanged: (value) => searchClients(value),
                decoration: InputDecoration(
                  hintText: 'Rechercher par nom ou téléphone...',
                  prefixIcon: Icon(Icons.search, color: Color(0xFF6366F1)),
                  filled: true,
                  fillColor: Color(0xFFF9FAFB),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xFF6366F1), width: 2),
                  ),
                ),
              ),
              SizedBox(height: 16),

              // Clients List
              Expanded(
                child: Obx(() {
                  if (isLoadingClients.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF6366F1),
                      ),
                    );
                  }

                  if (clientsList.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.people_outline,
                              size: 80, color: Colors.grey[300]),
                          SizedBox(height: 16),
                          Text(
                            'Aucun client trouvé',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: clientsList.length,
                    itemBuilder: (context, index) {
                      final client = clientsList[index];
                      final hasCredit = client.creditActuel != null &&
                          client.creditActuel! > 0;

                      return Container(
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selectedClient.value?.id == client.id
                                ? Color(0xFF6366F1)
                                : Color(0xFFE5E7EB),
                            width: selectedClient.value?.id == client.id ? 2 : 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 5,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: InkWell(
                          onTap: () {
                            selectClient(client);
                            Get.back();
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Padding(
                            padding: EdgeInsets.all(16),
                            child: Row(
                              children: [
                                // Avatar
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Text(
                                      client.nom.isNotEmpty
                                          ? client.nom[0].toUpperCase()
                                          : '?',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16),

                                // Client Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        client.fullName,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF1F2937),
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      if (client.telephone.isNotEmpty)
                                        Row(
                                          children: [
                                            Icon(Icons.phone,
                                                size: 14, color: Colors.grey[500]),
                                            SizedBox(width: 4),
                                            Text(
                                              client.telephone,
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),

                                // Credit Badge
                                if (hasCredit)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFEE2E2),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      '${client.creditActuel!.toStringAsFixed(0)} DA',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFDC2626),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),

              // Add New Client Button
              SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  Get.back();
                  // Navigate to add client screen if you have one
                  // Get.to(() => AddEditClientScreen());
                },
                icon: Icon(Icons.add),
                label: Text('Ajouter un nouveau client'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // ADD ANONYMOUS PRODUCT
  // =====================================================
  void addAnonymousProduct(double price, BuildContext context) {
    final product = ProductModel(
      id: 0,
      prixg: 0.0,
      priixbini: 0.0,
      prixt: price,
      nomproduit: "Product",
      time: DateTime.now().toIso8601String(),
      codebar: "0SF",
      idd: 0,
      stock: 0,
      anne: DateTime.now().year,
      mois: DateTime.now().month,
      etat: "true",
      exp: "",
      prixt2: price,
      verssement: 0.0,
      cridi: 0.0,
      nomfornuseur: "",
      numfornuseur: "",
      qt: 1,
      prixg2: 0.0,
      prixbini2: 0.0,
      qtac: 1,
      reference: "ANONYME",
    );

    products.add(product);
    calculateTotal(context);
    FocusScope.of(context).requestFocus(barcodeFocusNode.value);
  }
// =====================================================
// REPLACE THIS METHOD IN YOUR ProductController
// Line ~610-660
// =====================================================

  Future<String?> createFactureInDatabase({
    required int clientId,
    required double montantPaye,
  }) async {
    if (products.isEmpty) {
      Get.snackbar(
        "Error",
        "No products in cart",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return null;
    }

    try {
      final now = DateTime.now();
      final dateFacture =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
      final timeid = now.millisecondsSinceEpoch.toString();

      // =========================
      // Prepare Items
      // =========================
      List<Map<String, dynamic>> items = products.map((p) {
        // Quantity conversion (box mode → units)
        int actualQty = (p.isBoxMode && p.boxQuantity != null)
            ? (p.qt * p.boxQuantity!).toInt()
            : p.qt;

        // Correct unit price selection
        double prixUnitaire = (p.isBoxMode && p.hasBox)
            ? p.unitPriceFromBox
            : p.prixt;

        double prixGros = p.prixg;
        double prixTotal = prixUnitaire * actualQty;
        double benefice = (prixUnitaire - prixGros) * actualQty;

        return {
          'produit_id': p.id,
          'nomproduit': p.nomproduit,
          'codebar': p.codebar,
          'quantite': actualQty,
          'prix_unitaire': prixUnitaire,
          'prix_gros': prixGros,
          'prix_total': prixTotal,
          'benefice': benefice,
        };
      }).toList();

      // =========================
      // Calculate Total
      // =========================
      double montantTotal = items.fold(
        0.0,
            (sum, item) => sum + (item['prix_total'] as double),
      );

      // =========================
      // Prepare Facture Data
      // =========================
      var factureData = {
        'client_id': clientId,
        'date_facture': dateFacture,
        'timeid': timeid,
        'montant_total': montantTotal,
        'montant_paye': montantPaye,
        'user': 'admin',
        'notes': '',
        'items': items,
      };

      print('📤 Sending facture JSON:');
      print(json.encode(factureData));

      // =========================
      // IMPORTANT:
      // Android emulator must use 10.0.2.2
      // =========================
      var url = Uri.parse(
          "http://localhost/jam3iya/Facturea.php?action=create");

      var response = await http
          .post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(factureData),
      )
          .timeout(const Duration(seconds: 10));

      print('📥 Status: ${response.statusCode}');
      print('📥 Body: ${response.body}');

      // =========================
      // Check Empty Response
      // =========================
      if (response.body.isEmpty) {
        Get.snackbar(
          "Server Error",
          "Empty response from server",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return null;
      }

      // =========================
      // Detect PHP Fatal Errors
      // =========================
      if (response.body.trim().startsWith('<')) {
        Get.snackbar(
          "PHP Error",
          "Backend returned HTML (check PHP error log)",
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 5),
        );
        print("❌ PHP ERROR RESPONSE:");
        print(response.body);
        return null;
      }

      // =========================
      // Safe JSON Parse
      // =========================
      Map<String, dynamic> responseData;
      try {
        responseData = json.decode(response.body);
      } catch (e) {
        Get.snackbar(
          "Server Error",
          "Invalid JSON response",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return null;
      }

      // =========================
      // Handle Backend Result
      // =========================
      if (responseData['success'] == true) {
        Get.snackbar(
          "Success",
          "Facture ${responseData['numero_facture']} created",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return responseData['numero_facture'];
      } else {
        Get.snackbar(
          "Error",
          responseData['error'] ?? 'Unknown error',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return null;
      }
    } catch (e) {
      Get.snackbar(
        "Exception",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return null;
    }
  }

  // =====================================================
  // FETCH PRODUCT
  // =====================================================
  Future<void> fetchProductByBarcode(String barcode, BuildContext context) async {
    if (barcode.isEmpty) return;

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        body: {'codebar': barcode},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data != null && data['codebar'] != null) {
          final product = ProductModel.fromJson(data);
          product.qt = 1;

          int index =
          products.indexWhere((p) => p.codebar == product.codebar);
          if (index != -1) {
            increaseQuantity(products[index], context);
          } else {
            products.add(product);
          }

          if (data["stock"] == "0") {
            Get.snackbar('Alert', 'this product is out of stock',
                colorText: Colors.white, backgroundColor: Colors.red);
          } else if (data["stock"] == "1") {
            Get.snackbar('Alert', 'Only 1 piece left of this product.',
                colorText: Colors.white, backgroundColor: Colors.orange);
          }

          calculateTotal(context);
        } else {
          Get.snackbar("Not Found", "No product found with this barcode");
        }
      } else {
        Get.snackbar("Error", "Failed to fetch product from server");
      }
    } catch (e) {
      Get.snackbar("Error", "Exception occurred: $e");
    }

    FocusScope.of(context).requestFocus(barcodeFocusNode.value);
  }

  // =====================================================
  // QUANTITY
  // =====================================================
  void increaseQuantity(ProductModel product, BuildContext context) {
    product.qt++;
    products.refresh();
    calculateTotal(context);
  }

  void decreaseQuantity(ProductModel product, BuildContext context) {
    if (product.qt > 1) product.qt--;
    products.refresh();
    calculateTotal(context);
  }

  void updateQuantity(ProductModel product, String value, BuildContext context) {
    final newQt = int.tryParse(value);
    if (newQt != null && newQt > 0) {
      product.qt = newQt;
      products.refresh();
      calculateTotal(context);
    }
  }

  void removeProduct(ProductModel product, BuildContext context) {
    products.remove(product);
    calculateTotal(context);
    FocusScope.of(context).requestFocus(barcodeFocusNode.value);
  }

  // =====================================================
  // PRICE
  // =====================================================
  void changePrice(ProductModel product, double newPrice, BuildContext context) {
    if (product.isBoxMode) {
      product.prixt = newPrice;
    } else {
      product.prixt = newPrice;
      product.prixt2 = newPrice;
    }
    product.priixbini = product.prixt - product.prixg;
    products.refresh();
    calculateTotal(context);
  }

  // =====================================================
  // BOX MODE TOGGLE
  // =====================================================
  void toggleBoxMode(ProductModel product, BuildContext context) {
    if (!product.hasBox) return;

    if (product.isBoxMode) {
      // Switch from Box → Unit
      int totalUnits = (product.qt * product.boxQuantity!).toInt();
      product.qt = totalUnits;
      product.prixt = product.prixt;
      product.isBoxMode = false;

      Get.snackbar(
        'Mode Unité',
        'Quantité: $totalUnits unités, Prix: ${product.prixt.toStringAsFixed(2)} DA/unité',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: Duration(seconds: 1),
      );
    } else {
      // Switch from Unit → Box
      int boxes = (product.qt / product.boxQuantity!).ceil();
      product.qt = boxes;
      product.prixt = product.unitPriceFromBox;
      product.isBoxMode = true;

      Get.snackbar(
        'Mode Carton',
        'Quantité: $boxes carton(s), Prix: ${product.prixt.toStringAsFixed(2)} DA/unité',
        backgroundColor: Colors.blue,
        colorText: Colors.white,
        duration: Duration(seconds: 1),
      );
    }

    product.priixbini = product.prixt - product.prixg;
    products.refresh();
    calculateTotal(context);
  }

  // =====================================================
  // CALCULATE TOTAL
  // =====================================================
  void calculateTotal(BuildContext context) {
    totalPrice.value = products.fold(
      0.0,
          (sum, item) {
        if (item.isBoxMode && item.boxQuantity != null) {
          return sum + (item.qt * item.boxQuantity! * item.prixt);
        } else {
          return sum + (item.prixt * item.qt);
        }
      },
    );

    try {
      FocusScope.of(context).requestFocus(barcodeFocusNode.value);
    } catch (e) {
      barcodeFocusNode.value.requestFocus();
    }
  }
  // =====================================================
// UPDATED: CREATE FACTURE IN DATABASE (FIXED ENDPOINT)
// Replace this method in your ProductController
// =====================================================



  // =====================================================
  // CREATE FACTURE IN DATABASE
  // =====================================================
// =====================================================
// UPDATED: CREATE FACTURE IN DATABASE (FIXED ENDPOINT)
// Replace this method in your ProductController
// =====================================================

  // =====================================================
  // SUBMIT SALE (WITH OPTIONAL FACTURE CREATION)
  // =====================================================
  Future<void> submitSale({
    required String clientName,
    required double paye,
    required BuildContext context,
    bool createFacture = false, // NEW PARAMETER
  }) async {
    const saleApi = 'http://localhost/jam3iya/add_sale.php';

    final now = DateTime.now();
    final date = "${now.year}-${now.month}-${now.day}";
    final timeId = now.microsecondsSinceEpoch.toString();

    final saleData = {
      "products": products.map((p) {
        int actualQty = p.isBoxMode && p.boxQuantity != null
            ? (p.qt * p.boxQuantity!).toInt()
            : p.qt;

        return {
          "nom": clientName,
          "telephone": selectedClient.value?.telephone ?? "N/A",
          "nomproduit": p.nomproduit,
          "id": p.id,
          "prixt": p.prixt.toString(),
          "prixbene": p.priixbini.toString(),
          "date": date,
          "prixg": p.prixg.toString(),
          "idd": p.id.toString(),
          "codebar": p.codebar,
          "timeid": timeId,
          "etat": "salle",
          "unm": "user",
          "user": "admin",
          "taille": "",
          "numbon": "N/A",
          "verssement": paye / products.length,
          "cridi": cridi.value.toString(),
          "retour": "0",
          "qt": actualQty.toString(),
          "prixg2": p.prixg2.toString(),
          "prixbene2": p.prixbini2.toString(),
        };
      }).toList(),
    };

    try {
      final response = await http.post(
        Uri.parse(saleApi),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(saleData),
      );

      if (response.statusCode == 200) {
        // Create facture ONLY if requested (A4 button)
        if (createFacture && selectedClient.value != null) {
          String? factureNum = await createFactureInDatabase(
            clientId: selectedClient.value!.id,
            montantPaye: paye,
          );

          if (factureNum != null) {
            Get.snackbar(
              "Success",
              "Sale & Facture $factureNum created!",
              backgroundColor: Colors.green,
              colorText: Colors.white,
              duration: Duration(seconds: 2),
            );
          } else {
            Get.snackbar(
              "Warning",
              "Sale submitted but facture creation failed",
              backgroundColor: Colors.orange,
              colorText: Colors.white,
            );
          }
        } else {
          Get.snackbar(
            "Success",
            "Sale submitted successfully",
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        }

        products.clear();
        cridi.value = 0.0;
        clearClientSelection();

        try {
          calculateTotal(context);
        } catch (e) {
          print("Context error in calculateTotal: $e");
          totalPrice.value = 0.0;
        }
      } else {
        Get.snackbar("Error", "Failed to submit sale");
      }
    } catch (e) {
      Get.snackbar("Error", "Exception while submitting: $e");
    }

    try {
      if (context.mounted) {
        FocusScope.of(context).requestFocus(barcodeFocusNode.value);
      }
    } catch (e) {
      print("Focus error: $e");
      barcodeFocusNode.value.requestFocus();
    }
  }

  // =====================================================
  // PRINT PREVIEW - 58mm (WITHOUT FACTURE)
  // =====================================================
  Future<void> printPreview(String name, double paye) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String storeName = prefs.getString("boutique") ?? "Magasin";
    String storePhone = prefs.getString("telephone") ?? "";
    String storeAddress = prefs.getString("adrasse") ?? "";
    String logoPath = prefs.getString("logo") ?? "";

    final pdf = pw.Document();
    final now = DateTime.now();
    final dateStr = "${now.day}/${now.month}/${now.year}";
    final timeStr = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
    final invoiceId = now.millisecondsSinceEpoch.toString().substring(7);

    pw.ImageProvider? logoImage;
    if (logoPath.isNotEmpty) {
      try {
        final imageFile = File(logoPath);
        if (await imageFile.exists()) {
          final bytes = await imageFile.readAsBytes();
          logoImage = pw.MemoryImage(bytes);
        }
      } catch (e) {
        print("Erreur logo: $e");
      }
    }

    const int productsPerPage = 10;
    int totalPages = (products.length / productsPerPage).ceil();
    if (totalPages == 0) totalPages = 1;

    for (int pageIndex = 0; pageIndex < totalPages; pageIndex++) {
      int startIndex = pageIndex * productsPerPage;
      int endIndex = (startIndex + productsPerPage).clamp(0, products.length);
      List<ProductModel> pageProducts = products.sublist(startIndex, endIndex);
      bool isLastPage = (pageIndex == totalPages - 1);

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat(58 * PdfPageFormat.mm, double.infinity),
          build: (pw.Context context) {
            return pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // Header
                  pw.Center(
                    child: pw.Column(
                      children: [
                        if (logoImage != null && pageIndex == 0)
                          pw.Container(
                            width: 35,
                            height: 35,
                            margin: pw.EdgeInsets.only(bottom: 4),
                            child: pw.Image(logoImage, fit: pw.BoxFit.contain),
                          ),
                        pw.Text(
                          storeName,
                          style: pw.TextStyle(
                            fontSize: 11,
                            fontWeight: pw.FontWeight.bold,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                        if (storeAddress.isNotEmpty && pageIndex == 0)
                          pw.Text(
                            storeAddress,
                            style: pw.TextStyle(fontSize: 6, color: PdfColors.grey700),
                            textAlign: pw.TextAlign.center,
                            maxLines: 1,
                          ),
                        if (storePhone.isNotEmpty && pageIndex == 0)
                          pw.Text(
                            'Tel: $storePhone',
                            style: pw.TextStyle(fontSize: 6, color: PdfColors.grey700),
                            textAlign: pw.TextAlign.center,
                          ),
                      ],
                    ),
                  ),
                  pw.SizedBox(height: 6),
                  pw.Container(height: 1, color: PdfColors.grey800),
                  pw.SizedBox(height: 4),

                  if (pageIndex == 0) ...[
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          'Ticket: #$invoiceId',
                          style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
                        ),
                        pw.Text(
                          'Page ${pageIndex + 1}/$totalPages',
                          style: pw.TextStyle(fontSize: 6, color: PdfColors.grey700),
                        ),
                      ],
                    ),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          '$dateStr $timeStr',
                          style: pw.TextStyle(fontSize: 6, color: PdfColors.grey600),
                        ),
                        if (name.isNotEmpty)
                          pw.Text(
                            'Client: $name',
                            style: pw.TextStyle(fontSize: 6, color: PdfColors.grey600),
                          ),
                      ],
                    ),
                  ] else
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          'Ticket: #$invoiceId',
                          style: pw.TextStyle(fontSize: 6, color: PdfColors.grey600),
                        ),
                        pw.Text(
                          'Page ${pageIndex + 1}/$totalPages',
                          style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
                        ),
                      ],
                    ),

                  pw.SizedBox(height: 4),
                  pw.Container(height: 0.5, color: PdfColors.grey400),
                  pw.SizedBox(height: 6),

                  // Table Header
                  pw.Row(
                    children: [
                      pw.Expanded(
                        flex: 4,
                        child: pw.Text(
                          'Article',
                          style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
                        ),
                      ),
                      pw.Expanded(
                        flex: 1,
                        child: pw.Text(
                          'Qté',
                          style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
                          textAlign: pw.TextAlign.center,
                        ),
                      ),
                      pw.Expanded(
                        flex: 2,
                        child: pw.Text(
                          'P.U',
                          style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
                          textAlign: pw.TextAlign.right,
                        ),
                      ),
                      pw.Expanded(
                        flex: 2,
                        child: pw.Text(
                          'Total',
                          style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
                          textAlign: pw.TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                  pw.Container(
                    height: 0.5,
                    margin: pw.EdgeInsets.symmetric(vertical: 2),
                    color: PdfColors.grey800,
                  ),

                  // Products
                  ...pageProducts.map((p) {
                    int displayQty = p.isBoxMode && p.boxQuantity != null
                        ? (p.qt * p.boxQuantity!).toInt()
                        : p.qt;
                    final total = displayQty * p.prixt;

                    return pw.Column(
                      children: [
                        pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Expanded(
                              flex: 4,
                              child: pw.Column(
                                crossAxisAlignment: pw.CrossAxisAlignment.start,
                                children: [
                                  pw.Text(
                                    p.nomproduit,
                                    style: pw.TextStyle(fontSize: 7),
                                    maxLines: 2,
                                  ),
                                  if (p.isBoxMode && p.boxQuantity != null)
                                    pw.Text(
                                      '(${p.qt}×${p.boxQuantity!.toInt()})',
                                      style: pw.TextStyle(fontSize: 5, color: PdfColors.grey600),
                                    ),
                                ],
                              ),
                            ),
                            pw.Expanded(
                              flex: 1,
                              child: pw.Text(
                                '$displayQty',
                                style: pw.TextStyle(fontSize: 7),
                                textAlign: pw.TextAlign.center,
                              ),
                            ),
                            pw.Expanded(
                              flex: 2,
                              child: pw.Text(
                                '${p.prixt.toStringAsFixed(2)}',
                                style: pw.TextStyle(fontSize: 6),
                                textAlign: pw.TextAlign.right,
                              ),
                            ),
                            pw.Expanded(
                              flex: 2,
                              child: pw.Text(
                                '${total.toStringAsFixed(2)}',
                                style: pw.TextStyle(fontSize: 7, fontWeight: pw.FontWeight.bold),
                                textAlign: pw.TextAlign.right,
                              ),
                            ),
                          ],
                        ),
                        pw.Container(
                          height: 0.3,
                          margin: pw.EdgeInsets.symmetric(vertical: 2),
                          color: PdfColors.grey300,
                        ),
                      ],
                    );
                  }),

                  // Summary (last page only)
                  if (isLastPage) ...[
                    pw.SizedBox(height: 6),
                    pw.Container(height: 1.5, color: PdfColors.grey900),
                    pw.SizedBox(height: 6),

                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text('Sous-total:', style: pw.TextStyle(fontSize: 8)),
                        pw.Text(
                          '${totalPrice.value.toStringAsFixed(2)} DA',
                          style: pw.TextStyle(fontSize: 8),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),

                    if (paye > 0) ...[
                      pw.Container(
                        padding: pw.EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                        decoration: pw.BoxDecoration(
                          color: PdfColors.green50,
                          borderRadius: pw.BorderRadius.circular(2),
                        ),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              'Montant payé:',
                              style: pw.TextStyle(fontSize: 8, color: PdfColors.green900),
                            ),
                            pw.Text(
                              '${paye.toStringAsFixed(2)} DA',
                              style: pw.TextStyle(
                                fontSize: 8,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.green900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 3),
                    ],

                    if (cridi.value > 0) ...[
                      pw.Container(
                        padding: pw.EdgeInsets.symmetric(vertical: 3, horizontal: 4),
                        decoration: pw.BoxDecoration(
                          color: PdfColors.red50,
                          border: pw.Border.all(color: PdfColors.red300, width: 1),
                          borderRadius: pw.BorderRadius.circular(2),
                        ),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              'Reste à payer:',
                              style: pw.TextStyle(
                                fontSize: 8,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.red900,
                              ),
                            ),
                            pw.Text(
                              '${cridi.value.toStringAsFixed(2)} DA',
                              style: pw.TextStyle(
                                fontSize: 9,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.red900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      pw.SizedBox(height: 3),
                    ],

                    pw.Container(height: 1, color: PdfColors.grey800),
                    pw.SizedBox(height: 4),

                    pw.Container(
                      padding: pw.EdgeInsets.symmetric(vertical: 5, horizontal: 6),
                      decoration: pw.BoxDecoration(
                        color: PdfColors.grey900,
                        borderRadius: pw.BorderRadius.circular(3),
                      ),
                      child: pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text(
                            'TOTAL',
                            style: pw.TextStyle(
                              fontSize: 10,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.white,
                            ),
                          ),
                          pw.Text(
                            '${totalPrice.value.toStringAsFixed(2)} DA',
                            style: pw.TextStyle(
                              fontSize: 11,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    pw.SizedBox(height: 8),

                    pw.Center(
                      child: pw.Container(
                        padding: pw.EdgeInsets.all(4),
                        decoration: pw.BoxDecoration(
                          border: pw.Border.all(color: PdfColors.grey400, width: 1),
                          borderRadius: pw.BorderRadius.circular(3),
                        ),
                        child: pw.BarcodeWidget(
                          barcode: pw.Barcode.qrCode(),
                          data: 'TKT-$invoiceId',
                          width: 35,
                          height: 35,
                        ),
                      ),
                    ),

                    pw.SizedBox(height: 6),

                    pw.Center(
                      child: pw.Column(
                        children: [
                          pw.Text(
                            'Merci pour votre visite!',
                            style: pw.TextStyle(
                              fontSize: 8,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.SizedBox(height: 2),
                          pw.Text(
                            'À bientôt!',
                            style: pw.TextStyle(fontSize: 6, color: PdfColors.grey600),
                          ),
                        ],
                      ),
                    ),
                  ] else
                    pw.Container(
                      margin: pw.EdgeInsets.only(top: 10),
                      padding: pw.EdgeInsets.symmetric(vertical: 4),
                      child: pw.Center(
                        child: pw.Text(
                          '... Suite page ${pageIndex + 2} ...',
                          style: pw.TextStyle(
                            fontSize: 7,
                            fontStyle: pw.FontStyle.italic,
                            color: PdfColors.grey600,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      );
    }

    await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
  }

  // =====================================================
  // PRINT A4 WITH FACTURE CREATION
  // =====================================================
  Future<void> printPreviewA4WithFacture(String name, double paye) async {
    // Check if client is selected
    if (selectedClient.value == null) {
      Get.snackbar(
        "Error",
        "Client selection is required for A4 facture",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // First, create the facture in database
    String? factureNumero ='';

    if (factureNumero == null) {
      Get.snackbar(
        "Error",
        "Failed to create facture. Print cancelled.",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    // Then generate and print the PDF with facture number
    await _generateA4PDF(name, paye, factureNumero);

    // Show success message
    Get.snackbar(
      "Success",
      "Facture $factureNumero created and ready to print!",
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: Duration(seconds: 3),
    );
  }

  // =====================================================
  // GENERATE A4 PDF
  // =====================================================
  Future<void> _generateA4PDF(String name, double paye, String factureNumero) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String storeName = prefs.getString("boutique") ?? "Nom du Magasin";
    String storePhone = prefs.getString("telephone") ?? "";
    String storeFacebook = prefs.getString("facebook") ?? "";
    String storeAddress = prefs.getString("adrasse") ?? "";
    String storeNIF = prefs.getString("NIF") ?? "";
    String storeSIF = prefs.getString("SIF") ?? "";
    String storeRCN = prefs.getString("RCN") ?? "";
    String logoPath = prefs.getString("logo") ?? "";

    final pdf = pw.Document();
    final now = DateTime.now();
    final dateStr = "${now.day}/${now.month}/${now.year}";
    final timeStr = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

    pw.ImageProvider? logoImage;
    if (logoPath.isNotEmpty) {
      try {
        final imageFile = File(logoPath);
        if (await imageFile.exists()) {
          final bytes = await imageFile.readAsBytes();
          logoImage = pw.MemoryImage(bytes);
        }
      } catch (e) {
        print("Erreur de chargement du logo: $e");
      }
    }

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.all(40),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      if (logoImage != null)
                        pw.Container(
                          width: 80,
                          height: 80,
                          child: pw.Image(logoImage, fit: pw.BoxFit.contain),
                        ),
                      pw.SizedBox(width: 15),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            storeName,
                            style: pw.TextStyle(
                              fontSize: 24,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.blue900,
                            ),
                          ),
                          pw.SizedBox(height: 5),
                          if (storeAddress.isNotEmpty)
                            pw.Text(
                              storeAddress,
                              style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                            ),
                          if (storePhone.isNotEmpty)
                            pw.Text(
                              'Tél: $storePhone',
                              style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                            ),
                          if (storeFacebook.isNotEmpty)
                            pw.Text(
                              storeFacebook,
                              style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                            ),
                        ],
                      ),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'FACTURE',
                        style: pw.TextStyle(
                          fontSize: 28,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.blue900,
                        ),
                      ),
                      pw.SizedBox(height: 5),
                      pw.Text(
                        'N° Facture: $factureNumero',
                        style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                      ),
                      pw.Text(
                        'Date: $dateStr',
                        style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                      ),
                      pw.Text(
                        'Heure: $timeStr',
                        style: pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
                      ),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 10),
              pw.Divider(thickness: 2, color: PdfColors.blue900),
              pw.SizedBox(height: 20),

              // Company and Client Details
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Informations de l\'Entreprise',
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.blue900,
                        ),
                      ),
                      pw.SizedBox(height: 5),
                      if (storeNIF.isNotEmpty)
                        pw.Text('NIF: $storeNIF', style: pw.TextStyle(fontSize: 10)),
                      if (storeSIF.isNotEmpty)
                        pw.Text('NIS: $storeSIF', style: pw.TextStyle(fontSize: 10)),
                      if (storeRCN.isNotEmpty)
                        pw.Text('RC: $storeRCN', style: pw.TextStyle(fontSize: 10)),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Facturé à',
                        style: pw.TextStyle(
                          fontSize: 12,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.blue900,
                        ),
                      ),
                      pw.SizedBox(height: 5),
                      pw.Text(
                        name.isEmpty ? 'Client en Espèces' : name,
                        style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold),
                      ),
                      if (selectedClient.value != null && selectedClient.value!.telephone.isNotEmpty)
                        pw.Text(
                          'Tél: ${selectedClient.value!.telephone}',
                          style: pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
                        ),
                    ],
                  ),
                ],
              ),

              pw.SizedBox(height: 25),

              // Products Table
              pw.Table(
                border: pw.TableBorder.all(color: PdfColors.grey400, width: 0.5),
                children: [
                  pw.TableRow(
                    decoration: pw.BoxDecoration(color: PdfColors.blue900),
                    children: [
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'Produit',
                          style: pw.TextStyle(
                            color: PdfColors.white,
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'Qté',
                          style: pw.TextStyle(
                            color: PdfColors.white,
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 11,
                          ),
                          textAlign: pw.TextAlign.center,
                        ),
                      ),
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'Prix Unit.',
                          style: pw.TextStyle(
                            color: PdfColors.white,
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 11,
                          ),
                          textAlign: pw.TextAlign.right,
                        ),
                      ),
                      pw.Padding(
                        padding: pw.EdgeInsets.all(8),
                        child: pw.Text(
                          'Total',
                          style: pw.TextStyle(
                            color: PdfColors.white,
                            fontWeight: pw.FontWeight.bold,
                            fontSize: 11,
                          ),
                          textAlign: pw.TextAlign.right,
                        ),
                      ),
                    ],
                  ),
                  ...products.map((p) {
                    int displayQty = p.isBoxMode && p.boxQuantity != null
                        ? (p.qt * p.boxQuantity!).toInt()
                        : p.qt;
                    final total = displayQty * p.prixt;

                    return pw.TableRow(
                      decoration: pw.BoxDecoration(
                        color: products.indexOf(p) % 2 == 0
                            ? PdfColors.grey100
                            : PdfColors.white,
                      ),
                      children: [
                        pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                p.nomproduit,
                                style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                              ),
                              if (p.isBoxMode && p.boxQuantity != null)
                                pw.Text(
                                  '(${p.qt} carton × ${p.boxQuantity!.toInt()} unités)',
                                  style: pw.TextStyle(fontSize: 8, color: PdfColors.grey700),
                                ),
                            ],
                          ),
                        ),
                        pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(
                            '$displayQty',
                            style: pw.TextStyle(fontSize: 10),
                            textAlign: pw.TextAlign.center,
                          ),
                        ),
                        pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(
                            '${p.prixt.toStringAsFixed(2)} DA',
                            style: pw.TextStyle(fontSize: 10),
                            textAlign: pw.TextAlign.right,
                          ),
                        ),
                        pw.Padding(
                          padding: pw.EdgeInsets.all(8),
                          child: pw.Text(
                            '${total.toStringAsFixed(2)} DA',
                            style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
                            textAlign: pw.TextAlign.right,
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),

              pw.SizedBox(height: 20),

              // Totals
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.end,
                children: [
                  pw.Container(
                    width: 250,
                    child: pw.Column(
                      children: [
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text('Sous-total:', style: pw.TextStyle(fontSize: 11)),
                            pw.Text(
                              '${totalPrice.value.toStringAsFixed(2)} DA',
                              style: pw.TextStyle(fontSize: 11),
                            ),
                          ],
                        ),
                        pw.SizedBox(height: 5),
                        if (paye > 0)
                          pw.Row(
                            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Text('Payé:', style: pw.TextStyle(fontSize: 11)),
                              pw.Text(
                                '${paye.toStringAsFixed(2)} DA',
                                style: pw.TextStyle(fontSize: 11, color: PdfColors.green),
                              ),
                            ],
                          ),
                        pw.SizedBox(height: 5),
                        pw.Divider(thickness: 1.5, color: PdfColors.blue900),
                        pw.SizedBox(height: 5),
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              'TOTAL:',
                              style: pw.TextStyle(
                                fontSize: 14,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blue900,
                              ),
                            ),
                            pw.Text(
                              '${totalPrice.value.toStringAsFixed(2)} DA',
                              style: pw.TextStyle(
                                fontSize: 14,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColors.blue900,
                              ),
                            ),
                          ],
                        ),
                        if (cridi.value > 0)
                          pw.Container(
                            margin: pw.EdgeInsets.only(top: 5),
                            padding: pw.EdgeInsets.all(8),
                            decoration: pw.BoxDecoration(
                              color: PdfColors.red50,
                              border: pw.Border.all(color: PdfColors.red, width: 1),
                              borderRadius: pw.BorderRadius.circular(4),
                            ),
                            child: pw.Row(
                              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                              children: [
                                pw.Text(
                                  'Reste à payer:',
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.red900,
                                  ),
                                ),
                                pw.Text(
                                  '${cridi.value.toStringAsFixed(2)} DA',
                                  style: pw.TextStyle(
                                    fontSize: 12,
                                    fontWeight: pw.FontWeight.bold,
                                    color: PdfColors.red900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),

              pw.Spacer(),

              // QR Code
              pw.Center(
                child: pw.BarcodeWidget(
                  barcode: pw.Barcode.qrCode(),
                  data: factureNumero,
                  width: 100,
                  height: 100,
                ),
              ),

              pw.SizedBox(height: 15),

              // Footer
              pw.Center(
                child: pw.Text(
                  'Merci pour votre confiance!',
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.blue900,
                  ),
                ),
              ),
              pw.SizedBox(height: 5),
              pw.Center(
                child: pw.Text(
                  'Ceci est une facture générée automatiquement',
                  style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
                ),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
  }

  // =====================================================
  // BACKUP
  // =====================================================
  Future<void> downloadSqlBackup() async {
    try {
      final response = await http.get(Uri.parse('http://localhost/jam3iya/getdatabase.php'));
      if (response.statusCode == 200) {
        final directory = await getApplicationDocumentsDirectory();
        final filePath = '${directory.path}/jam3iya.sql';
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        Get.snackbar('Alert', 'Backup saved', colorText: Colors.white, backgroundColor: Colors.green);
      } else {
        Get.snackbar('Alert', 'Failed to download backup', colorText: Colors.white, backgroundColor: Colors.red);
      }
    } catch (e) {
      print("Error: $e");
    }
  }
}