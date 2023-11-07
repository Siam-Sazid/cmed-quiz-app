import 'package:get/get.dart';

import '../../../../base/base_binding.dart';
import '../presentation/controller/measurement_selected_options_device_controller.dart';


class MeasurementSelectedOptionsDeviceBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<MeasurementSelectedOptionsDeviceController>(() => MeasurementSelectedOptionsDeviceController(), fenix: true);
  }
}