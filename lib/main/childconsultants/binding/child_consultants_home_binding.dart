//import 'package:cmed_user_app_flutter/main/search/presentation/controller/search_home_controller.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/child_consultants_home_controller.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/iq_questions_controller.dart';
import 'package:get/get.dart';
import '';

import '../../../base/base_binding.dart';

class ChildConsultantsHomeBinding extends BaseBinding {
  @override
  void dependencies() {

    Get.lazyPut<ChildConsultantsHomeController>(() => ChildConsultantsHomeController(repository: Get.find()), fenix: true);
  }
}