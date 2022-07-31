import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../data/manage_family_member_api_data_provider.dart';
import '../data/manage_family_member_repository.dart';
import '../presentation/controller/manage_family_member_controller.dart';

class ManageFamilyMemberBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ManageFamilyMemberDataProvider());
    Get.put(ManageFamilyMemberRepository(Get.find<ManageFamilyMemberDataProvider>()));
    Get.put(ManageFamilyMemberController(
        repository: Get.find<ManageFamilyMemberRepository>()));
  }
}