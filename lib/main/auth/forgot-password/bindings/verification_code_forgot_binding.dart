import 'package:cmed_user_app_flutter/main/auth/forgot-password/data/forgot_password_repository.dart';
import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/controller/verification_code_forgot_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../data/verification_code_forgot_password_api_data_provider.dart';
import '../data/verification_code_forgot_password_repository.dart';

class VerificationCodeForgotBinding extends BaseBinding {
  @override
  void dependencies() {

    Get.put(VerificationCodeForgotPasswordDataProvider());
    Get.put(VerificationCodeForgotPasswordRepository(Get.find<VerificationCodeForgotPasswordDataProvider>()));
    Get.put(VerificationCodeForgotController(repository: Get.find<VerificationCodeForgotPasswordRepository>(),
        forgotPasswordRepository: Get.find<ForgotPasswordRepository>()
    ));
  }
}