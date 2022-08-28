import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../../base/base_binding.dart';
import '../../../data/family_member_data_provider.dart';
import '../../../data/family_member_repository.dart';
import '../presentation/controller/family_member_otp_verification_code_controller.dart';

class FamilyMemberOtpVerificationCodeBinding extends BaseBinding {
  @override
  void dependencies() {
    // Get.lazyPut<IDataProvider>(() => VerificationCodeDataProvider());
    // Get.lazyPut<IBaseRepository>(() => VerificationCodeRepository(Get.find()));
    // Get.lazyPut<VerificationCodeController>(() => VerificationCodeController(repository: Get.find()));

    Get.put(FamilyMemberDataProvider());
    Get.put(FamilyMemberRepository(Get.find<FamilyMemberDataProvider>()));
    Get.put(FamilyMemberOtpVerificationCodeController(familyMemberRepository: Get.find<FamilyMemberRepository>()));

    // Get.put(FamilyMemberDataProvider());
    // Get.put(FamilyMemberRepository(Get.find<FamilyMemberDataProvider>()));
    // Get.put(RegisterFamilyMemberController(familyMemberRepository: Get.find<FamilyMemberRepository>()));
  }
}
