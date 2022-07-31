import 'package:cmed_user_app_flutter/main/profile/presentation/controller/profile_tab_controller.dart';
import 'package:get/get.dart';
import '../../../base/base_binding.dart';

class ProfileTabBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<ProfileTabController>(() => ProfileTabController());
  }
}