import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../presentation/controller/blood_glucose_select_time_period_controller.dart';

class BloodGlucoseSelectTimePeriodBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<BloodGlucoseSelectTimePeriodController>(() => BloodGlucoseSelectTimePeriodController(repository: Get.find()), fenix: true);
  }
}