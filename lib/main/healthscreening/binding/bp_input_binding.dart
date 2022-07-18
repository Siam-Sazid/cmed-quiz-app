import 'package:cmed_user_app_flutter/main/healthscreening/presentation/controller/bp_input_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';

class BpInputBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<BpInputController>(() => BpInputController(repository: Get.find()), fenix: true);
  }
}