import 'package:cmed_user_app_flutter/main/familymember/data/family_member_data_provider.dart';
import 'package:cmed_user_app_flutter/main/familymember/data/family_member_repository.dart';
import 'package:cmed_user_app_flutter/main/home/data/home_data_provider.dart';
import 'package:cmed_user_app_flutter/main/home/data/home_repository.dart';
import 'package:cmed_user_app_flutter/main/home/presentation/controller/home_controller.dart';
import 'package:cmed_user_app_flutter/main/notification/data/notification_api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/notification/data/notification_repository.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/data/telemedicine_repository.dart';
import 'package:cmed_user_app_flutter/main/useractivity/domain/data/user_activity_api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/useractivity/domain/data/user_activity_repository.dart';
import 'package:cmed_user_app_flutter/widget/ads/data/ads_repository.dart';
import 'package:get/get.dart';
import '../../../base/base_binding.dart';
import '../../../widget/ads/data/ads_api_data_provider.dart';
import '../../profile/data/profile_data_provider.dart';
import '../../profile/data/profile_repository.dart';
import '../../telemedicine/data/telemedicine_data_provider.dart';


class HomeBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(HomeDataProvider());
    Get.put(HomeRepository(Get.find<HomeDataProvider>()));

    Get.put(AdsDataProvider());
    Get.put(AdsRepository(Get.find<AdsDataProvider>()));

    Get.put(NotificationDataProvider());
    Get.put(NotificationRepository(Get.find<NotificationDataProvider>()));

    Get.put(FamilyMemberDataProvider());
    Get.put(FamilyMemberRepository(Get.find<FamilyMemberDataProvider>()));

    Get.put(TelemedicineDataProvider());
    Get.put(TelemedicineRepository(Get.find<TelemedicineDataProvider>()));

    Get.put(ProfileDataProvider());
    Get.put(ProfileRepository(Get.find<ProfileDataProvider>()));

    Get.put(UserActivityDataProvider());
    Get.put(UserActivityRepository(Get.find<UserActivityDataProvider>()));

    Get.put(HomeController(
      repository: Get.find<HomeRepository>(),
      adsRepository: Get.find<AdsRepository>(),
      notificationBaseRepository: Get.find<NotificationRepository>(),
      familyMemberRepository: Get.find<FamilyMemberRepository>(),
      telemedicineRepository: Get.find<TelemedicineRepository>(),
      profileRepository: Get.find<ProfileRepository>(),
      userActivityRepository: Get.find<UserActivityRepository>(),
    ));
  }
}
