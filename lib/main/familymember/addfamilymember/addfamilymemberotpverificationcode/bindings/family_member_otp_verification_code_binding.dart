import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../../base/base_binding.dart';
import '../data/family_member_verification_code_api_data_provider.dart';
import '../data/family_member_verification_code_repository.dart';
import '../presentation/controller/family_member_otp_verification_code_controller.dart';

class FamilyMemberOtpVerificationCodeBinding extends BaseBinding {
  @override
  void dependencies() {
    // Get.lazyPut<IDataProvider>(() => VerificationCodeDataProvider());
    // Get.lazyPut<IBaseRepository>(() => VerificationCodeRepository(Get.find()));
    // Get.lazyPut<VerificationCodeController>(() => VerificationCodeController(repository: Get.find()));

    Get.put(FamilyMemberVerificationCodeDataProvider());
    Get.put(FamilyMemberVerificationCodeRepository(
        Get.find<FamilyMemberVerificationCodeDataProvider>()));
    Get.put(FamilyMemberOtpVerificationCodeController(
        repository: Get.find<FamilyMemberVerificationCodeRepository>()));
  }
}
