import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/main/masterdata/data/master_data_provider.dart';
import 'package:cmed_user_app_flutter/main/masterdata/data/master_data_repository.dart';
import 'package:get/get.dart';

import '../../../../base/base_binding.dart';
import '../data/login_api_data_provider.dart';
import '../data/login_repository.dart';


class LoginBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<LoginDataProvider>(() => LoginDataProvider());
    Get.lazyPut<LoginRepository>(() => LoginRepository(Get.find<LoginDataProvider>()));

    Get.lazyPut<MasterDataProvider>(() => MasterDataProvider());
    Get.lazyPut<MasterDataRepository>(() => MasterDataRepository(Get.find<MasterDataProvider>()));

    Get.lazyPut<LoginController>(() => LoginController(loginRepository: Get.find<LoginRepository>(),masterDataRepository:Get.find<MasterDataRepository>() ));
  }
}