import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class SignUpController extends IBaseController {
  final IBaseRepository repository;

  SignUpController({required this.repository});

  signUp(LoggedUserDTO userDTO) {
    if(isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getSignUpUrl()).then((value) {
      isLoading.value = false;
    });
  }

}