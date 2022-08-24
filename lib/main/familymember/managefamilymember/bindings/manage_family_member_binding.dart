import 'package:get/get.dart';
import '../../../../base/base_binding.dart';
import '../../data/family_member_data_provider.dart';
import '../../data/family_member_repository.dart';
import '../presentation/controller/manage_family_member_controller.dart';

class ManageFamilyMemberBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(FamilyMemberDataProvider());
    Get.put(FamilyMemberRepository(Get.find<FamilyMemberDataProvider>()));
    Get.put(ManageFamilyMemberController(familyMemberRepository: Get.find<FamilyMemberRepository>()));
  }
}