import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';
import '../data/sign_up_api_data_provider.dart';
import '../data/sign_up_repository.dart';
import '../presentation/controller/sign_up_controller.dart';

class SignUpBinding extends BaseBinding {
  @override
  void dependencies() {
    // Get.lazyPut<IDataProvider>(() => SignUpDataProvider());
    // Get.lazyPut<IBaseRepository>(() => SignUpRepository(Get.find()));
    // Get.lazyPut<SignUpController>(() => SignUpController(repository: Get.find<SignUpRepository>()));
    Get.put(SignUpDataProvider());
    Get.put(SignUpRepository(Get.find<SignUpDataProvider>()));
    Get.put(SignUpController(repository: Get.find<SignUpRepository>()));
  }
}