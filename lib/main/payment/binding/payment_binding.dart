import 'package:cmed_user_app_flutter/main/search/presentation/controller/search_home_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../presentation/controller/payment_controller.dart';

class PaymentBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<PaymentController>(() => PaymentController(repository: Get.find()), fenix: true);
  }
}