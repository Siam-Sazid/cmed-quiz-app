import 'package:cmed_user_app_flutter/main/healthrecord/presentation/controller/my_health_details_controller.dart';
import 'package:get/get.dart';

import '../../../base/base_binding.dart';
import '../data/my_health_api_data_provider.dart';
import '../data/my_health_repository.dart';

class MyHealthBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(MyHealthDataProvider());
    Get.put(MyHealthRepository(Get.find<MyHealthDataProvider>()));
    Get.put(
        MyHealthDetailsController(repository: Get.find<MyHealthRepository>()));
  }
}
