import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../presentation/controller/edit_family_member_controller.dart';

class EditFamilyMemberBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<EditFamilyMemberController>(() => EditFamilyMemberController(repository: Get.find()), fenix: true);
  }
}