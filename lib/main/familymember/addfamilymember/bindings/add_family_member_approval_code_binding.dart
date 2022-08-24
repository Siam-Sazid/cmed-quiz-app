
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../presentation/controller/add_family_member_approval_code_controller.dart';

class AddFamilyMemberApprovalCodeBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<AddFamilyMemberApprovalCodeController>(() => AddFamilyMemberApprovalCodeController(repository: Get.find()), fenix: true);
  }
}