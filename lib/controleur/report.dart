import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ReportController extends GetxController {
  var totalProducts = 0.obs;
  var totalProfit = 0.0.obs;
  var totalWholesale = 0.0.obs;
  var zakat = 0.0.obs;

  var inStock = 0.obs;
  var outOfStock = 0.obs;

  var topProducts = <Map<String, dynamic>>[].obs;

  var profitByMonth = <Map<String, dynamic>>[].obs;
  var profitByDay = <Map<String, dynamic>>[].obs;

  var isLoading = true.obs;
  var showMonthlyChart = true.obs; // Toggle between monthly and daily

  @override
  void onInit() {
    super.onInit();
    fetchReportData();
  }

  Future<void> fetchReportData({String? startDate, String? endDate}) async {
    print("this is ${startDate}this is end day ${endDate}");
    try {
      isLoading.value = true;

      final url = Uri.parse("http://127.0.0.1/jam3iya/report_api.php");
      final response = await http.post(
        url,
        body: jsonEncode({
          if (startDate != null && endDate != null) ...{
            'start_date': startDate,
            'end_date': endDate,
          }
        }),
        headers: {'Content-Type': 'application/json'},
      );

      final data = json.decode(response.body);

      if (data['status'] == 'success') {
        totalProducts.value = data['totalProducts'] ?? 0;
        totalProfit.value = double.tryParse(data['totalProfit'].toString()) ?? 0.0;
        totalWholesale.value = double.tryParse(data['totalWholesale'].toString()) ?? 0.0;
        zakat.value = double.tryParse(data['zakat'].toString()) ?? 0.0;
        inStock.value = data['inStock'] ?? 0;
        outOfStock.value = data['outOfStock'] ?? 0;
        // Parse top products with new fields
        topProducts.value = List<Map<String, dynamic>>.from(
          (data['topProducts'] ?? []).map((e) => {
            'nomproduit': e['nomproduit'],
            'codebar': e['codebar'],
            'qt': int.tryParse(e['qt'].toString()) ?? 0,
            'profit': double.tryParse(e['profit'].toString()) ?? 0.0,
            'wholesale': double.tryParse(e['wholesale'].toString()) ?? 0.0,
          }),
        );

        // Parse profit by month
        profitByMonth.value = List<Map<String, dynamic>>.from(
          (data['profitByMonth'] ?? []).map((e) => {
            'date': e['month'],
            'value': double.tryParse(e['profit'].toString()) ?? 0.0,
          }),
        );

        // Parse profit by day
        profitByDay.value = List<Map<String, dynamic>>.from(
          (data['profitByDay'] ?? []).map((e) => {
            'date': e['day'],
            'value': double.tryParse(e['profit'].toString()) ?? 0.0,
          }),
        );
      }
    } catch (e) {
      print('Error fetching report data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void toggleChartType() {
    showMonthlyChart.value = !showMonthlyChart.value;
  }
}
