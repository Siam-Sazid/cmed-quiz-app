import 'package:cmed_user_app_flutter/base/base_binding.dart';
import 'package:get/get.dart';

import 'full_image_controller.dart';

class FullImageBinding extends BaseBinding{
  @override
  void dependencies() {
    Get.put(FullImageController());
  }

}