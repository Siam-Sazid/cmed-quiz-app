import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';
import '../data/forgot_password_api_data_provider.dart';
import '../data/forgot_password_repository.dart';
import '../presentation/controller/forgot_password_controller.dart';

class ForgotPasswordBinding extends BaseBinding {
  @override
  void dependencies() {
    // Get.lazyPut<IDataProvider>(() => ForgotPasswordDataProvider());
    // Get.lazyPut<IBaseRepository>(() => ForgotPasswordRepository(Get.find()));
    // Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController(repository: Get.find()));

    Get.put(ForgotPasswordDataProvider());
    Get.put(ForgotPasswordRepository(Get.find<ForgotPasswordDataProvider>()));
    Get.put(ForgotPasswordController(repository: Get.find<ForgotPasswordRepository>()));
  }
}