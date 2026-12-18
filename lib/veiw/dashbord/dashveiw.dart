import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:get/get.dart';
import 'package:quickcounts/controleur/product.dart';
import 'package:quickcounts/inscri/datarecherche.dart';
import 'package:quickcounts/veiw/dashbord/Totalcard.dart';
import 'package:quickcounts/veiw/dashbord/bay.dart';
import 'package:quickcounts/veiw/dashbord/chnagesearch.dart';

class Dashbord extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());
  final TextEditingController barcodeController = TextEditingController();
  final FocusNode keyboardFocusNode = FocusNode();

  // ================= POPUP =================
  void showAnonymousProductPopup(BuildContext context) {
    final TextEditingController priceController = TextEditingController();
    final FocusNode priceFocus = FocusNode();

    Get.dialog(
      AlertDialog(
        title: Text("Ajouter Produit Anonyme"),
        content: TextField(
          controller: priceController,
          focusNode: priceFocus,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: "Prix (DA)",
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) {
            final price = double.tryParse(value);
            if (price != null && price > 0) {
              controller.addAnonymousProduct(price, context);
              Get.back();
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text("Fermer"),
          ),
          ElevatedButton(
            onPressed: () {
              final price = double.tryParse(priceController.text);
              if (price != null && price > 0) {
                controller.addAnonymousProduct(price, context);
                Get.back();
              }
            },
            child: Text("Ajouter"),
          ),
        ],
      ),
    );

    Future.delayed(
      const Duration(milliseconds: 100),
          () => priceFocus.requestFocus(),
    );
  }
  // ========================================

  @override
  Widget build(BuildContext context) {
    return RawKeyboardListener(
      focusNode: keyboardFocusNode,
      autofocus: true,
      onKey: (event) {
        if (event is RawKeyDownEvent &&
            (event.logicalKey == LogicalKeyboardKey.numpadAdd ||
                (event.logicalKey == LogicalKeyboardKey.equal &&
                    event.isShiftPressed))) {
          if (Get.isDialogOpen != true) {
            showAnonymousProductPopup(context);
          }
        }

        if (event is RawKeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.f1) {
          final name = controller.clientController.text;
          final paye =
              double.tryParse(controller.payeController.text) ?? 0.0;
          controller.submitSale(
              clientName: name, paye: paye, context: context);
        }

        if (event is RawKeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.f2) {
          final name = controller.clientController.text;
          final paye =
              double.tryParse(controller.payeController.text) ?? 0.0;
          controller.printPreview(name, paye).then((val) {
            controller.submitSale(
                clientName: name, paye: paye, context: context);
          });
        }

        if (event is RawKeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.f3) {
          final name = controller.clientController.text;
          final paye =
              double.tryParse(controller.payeController.text) ?? 0.0;
          controller. printPreviewA4WithFacture(name, paye);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Vente de Produits".tr,
                  style: TextStyle(color: Colors.black)),
              SearchOption(),
            ],
          ),
          backgroundColor: Colors.white,
        ),
        body: Padding(
          padding: EdgeInsets.all(12.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: barcodeController,
                      focusNode: controller.barcodeFocusNode.value,
                      inputFormatters: [UpperCaseTextFormatter()],
                      decoration: InputDecoration(
                        labelText: "Entrez le Code-barres".tr,
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (_) {
                        controller.fetchProductByBarcode(
                            barcodeController.text, context);
                        barcodeController.clear();
                      },
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: TypeAheadField<userr>(
                      textFieldConfiguration: TextFieldConfiguration(
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.search),
                          hintText: "le Nom du produit".tr,
                        ),
                      ),
                      suggestionsCallback: userrApi.getuser,
                      itemBuilder: (context, userr? suggestion) {
                        if (suggestion == null) {
                          return SizedBox.shrink();
                        }
                        return ListTile(
                          title: Text(
                              "${suggestion.name} / ${suggestion.nomfornuseur} DA"),
                          subtitle: Text("${suggestion.codebar}"),
                        );
                      },
                      onSuggestionSelected: (userr? suggestion) {
                        if (suggestion != null) {
                          controller.fetchProductByBarcode(
                              suggestion.codebar, context);
                        }
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Bay(),
              SizedBox(height: 20),

              Obx(
                    () => SizedBox(
                  height: MediaQuery.of(context).size.height * 0.45,
                  width: MediaQuery.of(context).size.width,
                  child: SingleChildScrollView(
                    child: DataTable(
                      columnSpacing: 8,
                      columns: [
                        DataColumn(label: Text("Produit".tr)),
                        DataColumn(label: Text("Prix".tr)),
                        DataColumn(label: Text("Mode".tr)),
                        DataColumn(label: Text("Qté".tr)),
                        DataColumn(label: Text("Qté Rest".tr)),
                        DataColumn(label: Text("Total".tr)),
                        DataColumn(label: Text("Actions".tr)),
                      ],
                      rows: controller.products.map((product) {
                        // Calculer les valeurs d'affichage selon le mode
                        String qtyDisplay;
                        String qtyHint;
                        double displayTotal;

                        if (product.isBoxMode && product.boxQuantity != null) {
                          // MODE CARTON
                          qtyDisplay = "${product.qt}"; // nombre de cartons
                          qtyHint = "Carton";
                          // Total = nombre_cartons × unités_par_carton × prix_unitaire
                          displayTotal = product.qt * product.boxQuantity! * product.prixt;
                        } else {
                          // MODE UNITÉ
                          qtyDisplay = "${product.qt}"; // nombre d'unités
                          qtyHint = "Unité";
                          // Total = unités × prix_unitaire
                          displayTotal = product.qt * product.prixt;
                        }

                        return DataRow(cells: [
                          // Nom du Produit
                          DataCell(
                            SizedBox(
                              width: 120,
                              child: Text(
                                product.nomproduit,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),

                          // Champ Prix
                          DataCell(
                            SizedBox(
                              width: 80,
                              child: TextFormField(
                                key: ValueKey('price_${product.codebar}_${product.prixt}_${product.isBoxMode}'),
                                initialValue: product.prixt.toStringAsFixed(2),
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                  filled: true,
                                  fillColor: product.isBoxMode
                                      ? Colors.blue.shade50
                                      : Colors.green.shade50,
                                  suffix: Text("DA", style: TextStyle(fontSize: 10)),
                                ),
                                style: TextStyle(
                                  color: product.isBoxMode
                                      ? Colors.blue.shade900
                                      : Colors.green.shade900,
                                  fontWeight: FontWeight.bold,
                                ),
                                onFieldSubmitted: (value) {
                                  controller.changePrice(
                                    product,
                                    double.tryParse(value) ?? product.prixt,
                                    context,
                                  );
                                },
                              ),
                            ),
                          ),

                          // Bouton Toggle Box/Unité
                          DataCell(
                            product.hasBox
                                ? ElevatedButton.icon(
                              onPressed: () {
                                controller.toggleBoxMode(product, context);
                              },
                              icon: Icon(
                                product.isBoxMode
                                    ? Icons.inventory_2
                                    : Icons.shopping_bag,
                                size: 16,
                              ),
                              label: Text(
                                product.isBoxMode ? "Carton" : "Unité",
                                style: TextStyle(fontSize: 12),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: product.isBoxMode
                                    ? Colors.blue
                                    : Colors.green,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                minimumSize: Size(95, 36),
                              ),
                            )
                                : Container(
                              padding: EdgeInsets.all(8),
                              child: Text(
                                "-",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
                          ),

                          // Champ Quantité avec +/-
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: Icon(Icons.remove, size: 18),
                                  padding: EdgeInsets.zero,
                                  constraints: BoxConstraints(),
                                  onPressed: () => controller.decreaseQuantity(product, context),
                                ),
                                SizedBox(width: 4),
                                Container(
                                  width: 70,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextFormField(
                                        key: ValueKey('qty_${product.codebar}_${product.qt}_${product.isBoxMode}'),
                                        initialValue: qtyDisplay,
                                        keyboardType: TextInputType.number,
                                        textAlign: TextAlign.center,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                                          border: OutlineInputBorder(),
                                          isDense: true,
                                        ),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                        onFieldSubmitted: (value) {
                                          controller.updateQuantity(product, value, context);
                                        },
                                        onChanged: (value) {
                                          if (value.isNotEmpty) {
                                            controller.updateQuantity(product, value, context);
                                          }
                                        },
                                      ),
                                      Text(
                                        qtyHint,
                                        style: TextStyle(
                                          fontSize: 9,
                                          color: product.isBoxMode ? Colors.blue : Colors.green,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 4),
                                IconButton(
                                  icon: Icon(Icons.add, size: 18),
                                  padding: EdgeInsets.zero,
                                  constraints: BoxConstraints(),
                                  onPressed: () => controller.increaseQuantity(product, context),
                                ),
                              ],
                            ),
                          ),
                          DataCell(
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${product.qtac} ",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),

                              ],
                            ),
                          ),
                          // Total
                          DataCell(
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${displayTotal.toStringAsFixed(2)} DA",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                if (product.isBoxMode && product.boxQuantity != null)
                                  Text(
                                    "(${product.qt} × ${product.boxQuantity!.toInt()} = ${(product.qt * product.boxQuantity!).toInt()} unités)",
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          // Action Supprimer
                          DataCell(
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => controller.removeProduct(product, context),
                            ),
                          ),
                        ]);
                      }).toList(),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Totalcard(),
            ],
          ),
        ),
      ),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}