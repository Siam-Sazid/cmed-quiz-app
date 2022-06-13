import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:get/get.dart';
import '../../../../api/api_data_provider.dart';
import '../data/login_api_data_provider.dart';
import '../data/login_repository.dart';


class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IRemoteDataProvider<UserDTO>>(() => LoginDataProvider());
    Get.lazyPut<LoginRepository<UserDTO>>(() => LoginRepository(provider: Get.find()));
    Get.lazyPut<LoginController>(() => LoginController(repository: Get.find()),fenix: true);
  }
}