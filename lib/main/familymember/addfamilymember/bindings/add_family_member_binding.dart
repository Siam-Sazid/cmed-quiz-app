
import 'package:cmed_user_app_flutter/main/familymember/data/family_member_data_provider.dart';
import 'package:cmed_user_app_flutter/main/familymember/data/family_member_repository.dart';
import 'package:get/get.dart';
import '../../../../base/base_binding.dart';
import '../presentation/controller/add_family_member_controller.dart';

class AddFamilyMemberBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(FamilyMemberDataProvider());
    Get.put(FamilyMemberRepository(Get.find<FamilyMemberDataProvider>()));
    Get.put(AddFamilyMemberController(familyMemberRepository: Get.find<FamilyMemberRepository>()));
  }
}