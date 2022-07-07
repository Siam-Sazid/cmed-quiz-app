import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:get/get.dart';
import '../../../../base/base_binding.dart';
import '../../../../base/base_repositroy.dart';
import '../data/login_api_data_provider.dart';
import '../data/login_repository.dart';


class LoginBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<IDataProvider>(() => LoginDataProvider());
    Get.lazyPut<IBaseRepository>(() => LoginRepository(Get.find()));
    Get.lazyPut<LoginController>(() => LoginController(repository: Get.find()),fenix: true);
  }
}