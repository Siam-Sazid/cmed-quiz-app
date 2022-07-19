import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../presentation/controller/bmi_input_controller.dart';

class BmiInputBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<BmiInputController>(() => BmiInputController(repository: Get.find()), fenix: true);
  }
}