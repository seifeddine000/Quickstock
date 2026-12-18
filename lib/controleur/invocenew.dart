import 'dart:async'; // Add this
import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quickcounts/controleur/Fournisseur.dart';

class ProductInInvoice {
  final String productName;
  final String codebar;
  final double quantity;
  final double unitPrice;
  final double totalPrice;
  final String exp;
  final String invoiceId;
  final String fournisseurId;

  ProductInInvoice({
    required this.productName,
    required this.codebar,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    required this.exp,
    required this.invoiceId,
    required this.fournisseurId,
  });

  factory ProductInInvoice.fromJson(Map<String, dynamic> json) {
    return ProductInInvoice(
      productName: json['product_name'],
      codebar: json['codebar'],
      quantity: double.tryParse(json['quantity'].toString()) ?? 0.0,
      unitPrice: double.tryParse(json['unit_price'].toString()) ?? 0.0,
      totalPrice: double.tryParse(json['total_price'].toString()) ?? 0.0,
      exp: json['exp'],
      invoiceId: json['invoice_id'].toString(),
      fournisseurId: json['fournisseur_id'].toString(),
    );
  }
}

class ProductInvoiceController extends GetxController {
  final products = <ProductInInvoice>[].obs;
  final isLoading = false.obs;
  RxDouble prix_totale_seul_factur = 0.0.obs;
  RxDouble prix_totale_factur = 0.0.obs;
  final String baseUrl = "http://localhost/jam3iya";

  final FournisseurController fournisseurController = Get.put(FournisseurController());

  Timer? _timer; // <-- for polling

  @override
  void onInit() {
    super.onInit();
    fetchProductsInInvoices();
    fournisseurController.fetchFournisseurs();
    _startPolling(); // start polling
  }

  /// ♻️ Real-time update every 10 seconds
  void _startPolling() {
    _timer?.cancel(); // cancel if already running
    _timer = Timer.periodic(const Duration(seconds: 10), (_) {
      fetchProductsInInvoices();
    });
  }

  /// 🧹 Cancel timer when controller is destroyed
  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  Future<void> fetchProductsInInvoices() async {
    isLoading.value = true;
    try {
      final response = await http.get(Uri.parse('$baseUrl/getproductinvoce.php'));
      if (response.statusCode == 200) {
        List data = json.decode(response.body);
        products.value = data.map((e) => ProductInInvoice.fromJson(e)).toList();
      } else {
        print("Error: ${response.body}");
      }
    } catch (e) {
      print("Exception in fetchProductsInInvoices: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Map<String, double> get totalPerInvoice {
    final Map<String, double> result = {};
    for (var p in products) {
      result[p.invoiceId] = (result[p.invoiceId] ?? 0.0) + (p.unitPrice*p.quantity);
    }
    return result;
  }

  Map<String, int> get productCountPerInvoice {
    final Map<String, int> result = {};
    for (var p in products) {
      result[p.invoiceId] = (result[p.invoiceId] ?? 0) + 1;
    }
    return result;
  }

  Map<String, String> get fournisseurNameById {
    final Map<String, String> result = {};
    for (var f in fournisseurController.fournisseurs) {
      result[f.id.toString()] = f.id.toString();
    }
    return result;
  }

  Map<String, List<ProductInInvoice>> get productsGroupedByInvoice {
    final Map<String, List<ProductInInvoice>> grouped = {};
    for (var product in products) {
      grouped.putIfAbsent(product.invoiceId, () => []).add(product);
    }
    return grouped;
  }
}
