import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:quickcounts/controleur/invocenew.dart';

class ProductInvoiceView extends StatefulWidget {

  ProductInvoiceView({super.key});

  @override
  State<ProductInvoiceView> createState() => _ProductInvoiceViewState();
}

class _ProductInvoiceViewState extends State<ProductInvoiceView> {
  final ProductInvoiceController controller = Get.put(ProductInvoiceController());

  final currencyFormat = NumberFormat.currency(locale: 'fr', symbol: 'DA');

  @override
  Widget build(BuildContext context) {
    return  Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      final grouped = controller.productsGroupedByInvoice;
      final totalPerInvoice = controller.totalPerInvoice;
      final productCountPerInvoice = controller.productCountPerInvoice;
      final fournisseurNames = controller.fournisseurNameById;

      if (grouped.isEmpty) {
        return  Center(child: Text("❗ Aucune facture trouvée.".tr));
      }

      return ListView(
        children: grouped.entries.map((entry) {
          final invoiceId = entry.key;
          final products = entry.value;
          final fournisseurId = products.first.fournisseurId;
          final fournisseurName = fournisseurNames[fournisseurId] ?? "🧍 Inconnu".tr;
          final productCount = productCountPerInvoice[invoiceId] ?? 0;
          final total = totalPerInvoice[invoiceId] ?? 0.0;

          return Card(
            margin: const EdgeInsets.all(10),
            child: ExpansionTile(
              title: Text("${"🧾 Facture".tr} #$invoiceId"),
              subtitle: Text(
                "🧍 $fournisseurName • 📦 $productCount ${"produits".tr} • 💰 ${currencyFormat.format(total)}",
              ),
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columnSpacing: 12,
                      columns: [
                        DataColumn(label: Text("🆔 ID".tr)),
                        DataColumn(label: Text("🛒 Produit".tr)),
                        DataColumn(label: Text("📇 Code-barres".tr)),
                        DataColumn(label: Text("🔢 Qte".tr)),
                        DataColumn(label: Text("💵 Prix".tr)),
                        DataColumn(label: Text("💰 Total".tr)),
                      ],
                      rows: products.map((product) {
                        return DataRow(cells: [
                          DataCell(Text(product.invoiceId.toString())),
                          DataCell(Text(product.productName)),
                          DataCell(Text(product.codebar)),
                          DataCell(Text(product.quantity.toString())),
                          DataCell(Text(currencyFormat.format(product.unitPrice))),
                          DataCell(Text(currencyFormat.format(product.totalPrice))),
                        ]);
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      );
    });
  }
}
