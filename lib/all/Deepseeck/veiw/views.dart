// lib/views/inventory_prediction_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ai_controller.dart';
import '../controllers/sales_controller.dart';

class InventoryPredictionView extends StatelessWidget {
  final SalesController salesController = Get.put(SalesController());
  //Get.put(AIController());
  final AIController aiController = Get.put(AIController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AI Inventory Predictions')),
      body: Column(
        children: [
          Obx(() => aiController.isPredicting.value
              ? LinearProgressIndicator()
              : ElevatedButton(
            onPressed: () => aiController.generatePredictions(
                salesController.sales),  // Fixed callback
            child: Text('Generate AI Predictions'),
          )),
          Expanded(
            child: Obx(() => _buildPredictionList()),
          ),
        ],
      ),
    );
  }

  Widget _buildPredictionList() {
    if (aiController.predictions.isEmpty) {
      return Center(child: Text('No predictions generated yet'));
    }

    return ListView(
      children: [
        _buildSection('Products to Reorder', aiController.predictions['reorders']),
        _buildSection('Slow Movers', aiController.predictions['slow_movers']),
        DataTable(
          columns: const [
            DataColumn(label: Text('Product ID')),
            DataColumn(label: Text('Name')),
            DataColumn(label: Text('Predicted Demand')),
            DataColumn(label: Text('Confidence')),
          ],
          rows: (aiController.predictions['predictions'] as List?)?.map((p) {
            return DataRow(
              cells: [
                DataCell(Text(p['product_id']?.toString() ?? 'N/A')),
                DataCell(Text(p['product_name']?.toString() ?? 'N/A')),
                DataCell(Text(p['predicted_sales']?.toString() ?? 'N/A')),
                DataCell(Text(
                    '${(p['confidence'] * 100)?.toStringAsFixed(1) ?? '0'}%')),
              ],
            );
          })?.toList() ?? [],
        ),
      ],
    );
  }

  Widget _buildSection(String title, List<dynamic>? items) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            ...?items?.map((item) => Text('- ${item.toString()}')).toList(),
          ],
        ),
      ),
    );
  }
}