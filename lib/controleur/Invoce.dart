import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/Model/Invoce.dart';

class InvoiceController extends GetxController {
  var invoices = <Invoice>[].obs;
  var filteredInvoices = <Invoice>[].obs;
  var isLoading = false.obs;

  String currentNameFilter = '';
  String currentDateFilter = '';

  // Fetch all invoices
  Future<void> fetchInvoices() async {
    isLoading.value = true;
    try {
      final response = await http.get(Uri.parse('http://localhost/jam3iya/get_invoices.php'));
      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        invoices.value = List<Invoice>.from(data.map((item) => Invoice.fromJson(item)));
        filterInvoices(); // Apply filters after loading
      } else {
        throw Exception('Failed to load invoices');
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  // Filter invoices by name and date
  void filterInvoices({String? name, String? date}) {
    // Update current filters
    if (name != null) currentNameFilter = name;
    if (date != null) currentDateFilter = date;

    filteredInvoices.value = invoices.where((invoice) {
      final matchesName = currentNameFilter.isEmpty ||
          invoice.note.toLowerCase().contains(currentNameFilter.toLowerCase());
      final matchesDate = currentDateFilter.isEmpty ||
          invoice.dateFacture.contains(currentDateFilter);
      return matchesName && matchesDate;
    }).toList();
  }

  // Create a new invoice
  Future<void> createInvoice(Invoice invoice) async {
    print("Sending invoice: ${invoice.toJson()}");

    final response = await http.post(
      Uri.parse('http://localhost/jam3iya/add_invoice.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(invoice.toJson()),
    );

    if (response.statusCode == 200) {
      print("Invoice created successfully.");
      await fetchInvoices();
    } else {
      print("Failed to create invoice. Status code: ${response.statusCode}");
      throw Exception('Failed to create invoice');
    }
  }


  // Update an existing invoice
  Future<void> updateInvoice(Invoice invoice) async {
    final response = await http.post(
      Uri.parse('http://localhost/jam3iya/update_invoice.php'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(invoice.toJson()),
    );

    if (response.statusCode == 200) {
      await fetchInvoices(); // Refresh invoice list after update
    } else {
      throw Exception('Failed to update invoice');
    }
  }

  // Delete an invoice
  Future<void> deleteInvoice(int invoiceId) async {
    final response = await http.post(
      Uri.parse('http://localhost/jam3iya/delete_invoice.php'),
      body: json.encode({'invoice_id': invoiceId}),
    );

    if (response.statusCode == 200) {
      await fetchInvoices(); // Refresh invoice list after deletion
    } else {
      throw Exception('Failed to delete invoice');
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchInvoices(); // Fetch on controller load
  }
}
