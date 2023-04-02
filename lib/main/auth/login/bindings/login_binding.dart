import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/main/familymember/data/family_member_data_provider.dart';
import 'package:cmed_user_app_flutter/main/masterdata/data/master_data_provider.dart';
import 'package:cmed_user_app_flutter/main/masterdata/data/master_data_repository.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/data/telemedicine_data_provider.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/data/telemedicine_repository.dart';
import 'package:cmed_user_app_flutter/main/useractivity/domain/data/user_activity_api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/useractivity/domain/data/user_activity_repository.dart';
import 'package:get/get.dart';

import '../../../../base/base_binding.dart';
import '../../../familymember/data/family_member_repository.dart';
import '../data/login_api_data_provider.dart';
import '../data/login_repository.dart';


class LoginBinding extends BaseBinding {
  @override
  void dependencies() {

    Get.put(LoginDataProvider());
    Get.put(LoginRepository(Get.find<LoginDataProvider>()));

    Get.put(MasterDataProvider());
    Get.put(MasterDataRepository(Get.find<MasterDataProvider>()));

    Get.put(MasterDataProvider());
    Get.put(MasterDataRepository(Get.find<MasterDataProvider>()));

    Get.put(UserActivityDataProvider());
    Get.put(UserActivityRepository(Get.find<UserActivityDataProvider>()));

    Get.put(TelemedicineDataProvider());
    Get.put(TelemedicineRepository(Get.find<TelemedicineDataProvider>()));

    Get.put(LoginController(loginRepository: Get.find<LoginRepository>(),masterDataRepository:Get.find<MasterDataRepository>(),userActivityRepository:Get.find<UserActivityRepository>(),telemedicineRepository:Get.find<TelemedicineRepository>()));
  }
}