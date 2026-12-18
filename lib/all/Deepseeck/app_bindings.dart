// lib/app_bindings.dart
import 'package:get/get.dart';
import 'package:quickcounts/all/Deepseeck/controllers/ai_controller.dart';
import 'package:quickcounts/all/Deepseeck/controllers/sales_controller.dart';
import 'package:quickcounts/all/Deepseeck/services/ai_service.dart';
import 'package:quickcounts/all/Deepseeck/services/sales_service.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    SalesController salesController = Get.put(SalesController());
    SalesService SalesServiceController = Get.put(SalesService());
    AIService AIServiceController = Get.put(AIService());
    AIController AIControllerController = Get.put(AIController());
   /* Get.lazyPut(() => SalesService());
    Get.lazyPut(() => AIService());
    Get.lazyPut(() => SalesController());
    Get.lazyPut(() => AIController());*/
  }
}