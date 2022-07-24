

import 'package:get/get.dart';

import '../../../base/base_binding.dart';
import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../data/my_health_api_data_provider.dart';
import '../data/my_health_repository.dart';
import '../presentation/controller/my_health_controller.dart';

class MyHealthBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<IDataProvider>(() => MyHealthDataProvider());
    Get.lazyPut<IBaseRepository>(() => MyHealthRepository(Get.find()));
    Get.lazyPut<MyHealthController>(() => MyHealthController(repository: Get.find()));
  }
}