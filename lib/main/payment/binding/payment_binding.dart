import 'package:get/get.dart';
import '../../../base/base_binding.dart';
import '../presentation/controller/payment_controller.dart';

class PaymentBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<PaymentController>(() => PaymentController(repository: Get.find()), fenix: true);
  }
}