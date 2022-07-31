
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../presentation/controller/add_family_member_controller.dart';

class AddFamilyMemberBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<AddFamilyMemberController>(() => AddFamilyMemberController(repository: Get.find()), fenix: true);
  }
}