import 'package:get/get.dart';

import '../../../base/base_binding.dart';
import '../data/my_health_api_data_provider.dart';
import '../data/my_health_repository.dart';
import '../presentation/controller/my_health_controller.dart';

class MyHealthBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(MyHealthDataProvider());
    Get.put(MyHealthRepository(Get.find<MyHealthDataProvider>()));
    Get.put(MyHealthController(repository: Get.find<MyHealthRepository>()));
  }
}
