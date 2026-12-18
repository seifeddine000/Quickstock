// lib/controllers/sales_controller.dart
import 'package:get/get.dart';
import 'package:quickcounts/all/Deepseeck/models/sale_model.dart';import 'package:quickcounts/all/Deepseeck/services/sales_service.dart';

class SalesController extends GetxController {
  final SalesService salesService = Get.put(SalesService());
  final RxList<Sale> sales = <Sale>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onReady() {
    fetchSales();
    super.onReady();
  }

  Future<void> fetchSales() async {
    try {
      isLoading.value = true;
      sales.value = await salesService.fetchSales();
    } finally {
      isLoading.value = false;
    }
  }
}