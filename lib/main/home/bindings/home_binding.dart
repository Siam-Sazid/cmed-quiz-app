import 'package:cmed_user_app_flutter/main/familymember/data/family_member_data_provider.dart';
import 'package:cmed_user_app_flutter/main/familymember/data/family_member_repository.dart';
import 'package:cmed_user_app_flutter/main/home/data/home_data_provider.dart';
import 'package:cmed_user_app_flutter/main/home/data/home_repository.dart';
import 'package:cmed_user_app_flutter/main/home/presentation/controller/home_controller.dart';
import 'package:cmed_user_app_flutter/main/notification/data/notification_api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/notification/data/notification_repository.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../data/doctor_api_data_provider.dart';
import '../data/doctor_repository.dart';

class HomeBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(HomeDataProvider());
    Get.put(HomeRepository(Get.find<HomeDataProvider>()));

    Get.put(DoctorInfoDataProvider());
    Get.put(DoctorInfoRepository(Get.find<DoctorInfoDataProvider>()));

    Get.put(NotificationDataProvider());
    Get.put(NotificationRepository(Get.find<NotificationDataProvider>()));

    Get.put(FamilyMemberDataProvider());
    Get.put(FamilyMemberRepository(Get.find<FamilyMemberDataProvider>()));

    Get.put(HomeController(
      repository: Get.find<HomeRepository>(),
      doctorInfoRepository: Get.find<DoctorInfoRepository>(),
      notificationBaseRepository: Get.find<NotificationRepository>(),
      familyMemberRepository: Get.find<FamilyMemberRepository>(),
    ));
  }
}
