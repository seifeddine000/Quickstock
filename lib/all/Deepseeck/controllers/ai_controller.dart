// lib/controllers/ai_controller.dart
import 'package:get/get.dart';
import 'package:quickcounts/all/Deepseeck/models/sale_model.dart';
import '../services/ai_service.dart';

class AIController extends GetxController {
  final AIService aiService = Get.find();
  final RxMap<String, dynamic> predictions = <String, dynamic>{}.obs;
  final RxBool isPredicting = false.obs;

  Future<void> generatePredictions(List<Sale> sales) async {
    try {
      isPredicting.value = true;
      predictions.value = await aiService.getPredictions(sales);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isPredicting.value = false;
    }
  }
}