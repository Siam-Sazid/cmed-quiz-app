import 'package:cmed_user_app_flutter/main/profile/presentation/controller/profile_tab_controller.dart';
import 'package:get/get.dart';
import '../../../base/base_binding.dart';
import '../../address/data/address_data_provider.dart';
import '../../address/data/address_repository.dart';
import '../../fileloader/data/image_upload_download_data_provider.dart';
import '../../fileloader/data/image_upload_download_repository.dart';
import '../data/profile_data_provider.dart';
import '../data/profile_repository.dart';
import '../presentation/controller/lifestyle_profile_controller.dart';
import '../presentation/controller/medical_profile_controller.dart';
import '../presentation/controller/personal_profile_controller.dart';

class ProfileTabBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<ProfileTabController>(() => ProfileTabController());

    Get.put(ProfileDataProvider());
    Get.put(ProfileRepository(Get.find<ProfileDataProvider>()));

    Get.put(AddressDataProvider());
    Get.put(AddressRepository(Get.find<AddressDataProvider>()));

    Get.put(ImageUploadDownloadDataProvider());
    Get.put(ImageUploadDownloadRepository(Get.find<ImageUploadDownloadDataProvider>()));


    Get.lazyPut<PersonalProfileController>(() => PersonalProfileController(repository: Get.find<ProfileRepository>(),addressRepository:  Get.find<AddressRepository>(),uploadDownloadRepository:  Get.find<ImageUploadDownloadRepository>()));
    Get.lazyPut<MedicalProfileController>(() => MedicalProfileController(repository: Get.find<ProfileRepository>()));
    Get.lazyPut<LifeStyleProfileController>(() => LifeStyleProfileController(repository: Get.find<ProfileRepository>()));
  }
}