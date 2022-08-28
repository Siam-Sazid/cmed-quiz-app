import 'package:cmed_user_app_flutter/main/profile/data/profile_data_provider.dart';
import 'package:cmed_user_app_flutter/main/profile/data/profile_repository.dart';
import 'package:get/get.dart';
import '../../../base/base_binding.dart';
import '../presentation/controller/personal_profile_controller.dart';

class PersonalProfileBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ProfileDataProvider());
    Get.put(ProfileRepository(Get.find<ProfileDataProvider>()));
    Get.lazyPut<PersonalProfileController>(() => PersonalProfileController(repository: Get.find<ProfileRepository>()));
  }
}