import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quickcounts/Model/Invoce.dart';
import 'package:quickcounts/controleur/Invoce.dart';

class InvoicePage extends StatelessWidget {
  final InvoiceController controller = Get.put(InvoiceController());
  final TextEditingController nameFilterController = TextEditingController();
  final TextEditingController dateFilterController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('📝 Invoices'.tr,style: TextStyle(color: Colors.black),),
        backgroundColor: Colors.white,

        centerTitle: false,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Filter Fields
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: nameFilterController,
                        decoration: InputDecoration(
                          labelText: '🔍 Filter by Name'.tr,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onChanged: (value) {
                          controller.filterInvoices(
                            name: value,
                            date: dateFilterController.text,
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: dateFilterController,
                        decoration: InputDecoration(
                          labelText: '📅 Filter by Date (yyyy-mm-dd)'.tr,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onChanged: (value) {
                          controller.filterInvoices(
                            name: nameFilterController.text,
                            date: value,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // Invoice Table
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(child: CircularProgressIndicator());
                }

                final invoices = controller.filteredInvoices;

                if (invoices.isEmpty) {
                  return Center(
                    child: Text('😕 No invoices found.'.tr,
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*0.3,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: DataTable(
                        columnSpacing: 20,
                        columns: [
                          DataColumn(label: Text('🏢 Fournisseur'.tr)),
                          DataColumn(label: Text('📅 Date'.tr)),
                          DataColumn(label: Text('💰 Total'.tr)),

                          DataColumn(label: Text('🔎 Actions'.tr)),
                        ],
                        rows: invoices.map((invoice) {
                          return DataRow(
                            cells: [
                              DataCell(Text('${invoice.fournisseurname}')),
                              DataCell(Text(invoice.dateFacture)),
                              DataCell(Text('\$${invoice.totalAmount.toStringAsFixed(2)}')),
                              DataCell(
                                IconButton(
                                  icon: Icon(Icons.visibility, color: Colors.teal),
                                  tooltip: 'View Details'.tr,
                                  onPressed: () => showInvoiceDetailsDialog(invoice),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  void showInvoiceDetailsDialog(Invoice invoice) {
    Get.defaultDialog(
      title: '📄 Invoice Details'.tr,
      titleStyle: TextStyle(fontWeight: FontWeight.bold),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${"🏢 Fournisseur:".tr} ${invoice.fournisseurname}'),
            Text('${"📅 Date:".tr} ${invoice.dateFacture}'),
            Text('${"📝 Note:".tr} ${invoice.note}'),
            Divider(),
            Text('${"🛒 Products:".tr}', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            ...invoice.products.map((p) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('📦 ${p.productName}'.tr),
                  Text('${"➕ Quantity:".tr} ${p.quantity} x \$${p.unitPrice}'),
                  Text('${"💲 Total:".tr} \$${p.totalPrice}'),
                  Divider(),
                ],
              ),
            )),
            SizedBox(height: 10),
            Text(
              '${"💰 Total Invoice Amount:".tr} \$${invoice.totalAmount.toStringAsFixed(2)}',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      confirm: TextButton(
        onPressed: () => Get.back(),
        child: Text('${"✅ Close".tr}'),
      ),
    );
  }
}
