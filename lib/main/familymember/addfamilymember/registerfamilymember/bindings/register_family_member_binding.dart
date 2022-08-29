import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/registerfamilymember/presentation/controller/register_family_member_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../../base/base_binding.dart';
import '../../../data/family_member_data_provider.dart';
import '../../../data/family_member_repository.dart';


class RegisterFamilyMemberBinding extends BaseBinding {
  @override
  void dependencies() {
    // Get.put(RegisterFamilyMemberDataProvider());
    // Get.put(RegisterFamilyMemberRepository(Get.find<RegisterFamilyMemberDataProvider>()));
    // Get.put(RegisterFamilyMemberController(repository: Get.find<RegisterFamilyMemberRepository>()));
    Get.put(FamilyMemberDataProvider());
    Get.put(FamilyMemberRepository(Get.find<FamilyMemberDataProvider>()));
    Get.put(RegisterFamilyMemberController(familyMemberRepository: Get.find<FamilyMemberRepository>()));
  }
}