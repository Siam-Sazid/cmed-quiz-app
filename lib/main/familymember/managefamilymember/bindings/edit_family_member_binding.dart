import 'package:get/get.dart';
import '../../../../base/base_binding.dart';
import '../../data/family_member_data_provider.dart';
import '../../data/family_member_repository.dart';
import '../presentation/controller/edit_family_member_controller.dart';

class EditFamilyMemberBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(FamilyMemberDataProvider());
    Get.put(FamilyMemberRepository(Get.find<FamilyMemberDataProvider>()));
    Get.lazyPut<EditFamilyMemberController>(() => EditFamilyMemberController(repository: Get.find<FamilyMemberRepository>()));
  }
}