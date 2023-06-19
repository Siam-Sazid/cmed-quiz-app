import 'package:cmed_user_app_flutter/base/base_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/bmi_height_input_controller.dart';
import 'package:get/get.dart';

class BMIAutoInputBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<BmiHeightInputController>(() => BmiHeightInputController());
  }
}
