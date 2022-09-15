import 'package:cmed_user_app_flutter/main/auth/signup/data/sign_up_repository.dart';
import 'package:get/get.dart';
import '../../../../base/base_binding.dart';
import '../../signup/data/sign_up_api_data_provider.dart';
import '../data/verification_code_api_data_provider.dart';
import '../data/verification_code_repository.dart';
import '../presentation/controller/verification_code_controller.dart';

class VerificationCodeBinding extends BaseBinding {
  @override
  void dependencies() {
    // Get.lazyPut<IDataProvider>(() => VerificationCodeDataProvider());
    // Get.lazyPut<IBaseRepository>(() => VerificationCodeRepository(Get.find()));
    // Get.lazyPut<VerificationCodeController>(() => VerificationCodeController(repository: Get.find()));

    Get.put(SignUpDataProvider());
    Get.put(SignUpRepository(Get.find<SignUpDataProvider>()));

    Get.put(VerificationCodeDataProvider());
    Get.put(VerificationCodeRepository(Get.find<VerificationCodeDataProvider>()));
    Get.put(VerificationCodeController(repository: Get.find<VerificationCodeRepository>(), signUpRepository: Get.find<SignUpRepository>()));
  }
}