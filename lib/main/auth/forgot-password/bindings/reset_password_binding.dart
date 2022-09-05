import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';
import '../data/changed_password_api_data_provider.dart';
import '../data/changed_password_repository.dart';
import '../data/forgot_password_api_data_provider.dart';
import '../data/forgot_password_repository.dart';
import '../data/reset_password_api_data_provider.dart';
import '../data/reset_password_repository.dart';
import '../presentation/controller/changed_password_controller.dart';
import '../presentation/controller/forgot_password_controller.dart';
import '../presentation/controller/reset_password_controller.dart';

class ResetPasswordBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ResetPasswordDataProvider());
    Get.put(ResetPasswordRepository(Get.find<ResetPasswordDataProvider>()));
    Get.put(ResetPasswordController(repository: Get.find<ResetPasswordRepository>()));
  }
}