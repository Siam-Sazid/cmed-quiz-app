import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../presentation/controller/measurement_selected_options_controller.dart';


class MeasurementSelectedOptionsBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<MeasurementSelectedOptionsController>(() => MeasurementSelectedOptionsController(repository: Get.find()), fenix: true);
  }
}