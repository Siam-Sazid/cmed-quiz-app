import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../presentation/controller/blood_glucose_input_controller.dart';
import '../presentation/controller/blood_glucose_select_time_period_controller.dart';
import '../presentation/controller/oxygen_saturation_controller.dart';

class OxygenSaturationInputBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<OxygenSaturationController>(() =>OxygenSaturationController(repository: Get.find()), fenix: true);
  }
}