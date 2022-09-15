import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/main/familymember/data/family_member_data_provider.dart';
import 'package:cmed_user_app_flutter/main/masterdata/data/master_data_provider.dart';
import 'package:cmed_user_app_flutter/main/masterdata/data/master_data_repository.dart';
import 'package:get/get.dart';

import '../../../../base/base_binding.dart';
import '../../../familymember/data/family_member_repository.dart';
import '../data/login_api_data_provider.dart';
import '../data/login_repository.dart';


class LoginBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<LoginDataProvider>(() => LoginDataProvider());
    Get.lazyPut<LoginRepository>(() => LoginRepository(Get.find<LoginDataProvider>()));

    Get.lazyPut<MasterDataProvider>(() => MasterDataProvider());
    Get.lazyPut<MasterDataRepository>(() => MasterDataRepository(Get.find<MasterDataProvider>()));

    Get.lazyPut<FamilyMemberDataProvider>(() => FamilyMemberDataProvider());
    Get.lazyPut<FamilyMemberRepository>(() => FamilyMemberRepository(Get.find<FamilyMemberDataProvider>()));

    Get.lazyPut<LoginController>(() => LoginController(loginRepository: Get.find<LoginRepository>(),masterDataRepository:Get.find<MasterDataRepository>(),familyMemberRepository: Get.find<FamilyMemberRepository>()));
  }
}