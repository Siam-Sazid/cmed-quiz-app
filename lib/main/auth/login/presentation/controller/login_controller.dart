import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/login_response_dto.dart';
import 'package:get/get.dart';
import 'package:jwt_decode/jwt_decode.dart';
import '../../../../../prefkey/pref_key.dart';

class LoginController extends IBaseController {
  final IBaseRepository repository;

  LoginController({required this.repository});

  login(String userName, String password) {
    if(isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getLoginUrl(userName,password)).then((value) {
      if(value != null && value is LoginResponseDTO){
        loggedIn(value);
        isSuccess.value = true;
      }else {
        isSuccess.value = false;
      }
      isLoading.value = false;
    });
  }

  loggedIn(LoginResponseDTO responseDTO){
    getStorage.write(PrefKey.keyIsLoggedIn, true);
    getStorage.write(PrefKey.keyAccessToken, responseDTO.accessToken);
    getStorage.write(PrefKey.keyAccessRefreshToken, responseDTO.refreshToken);
    getStorage.write(PrefKey.keyLoggedUserDTO, Jwt.parseJwt(responseDTO.accessToken??''));
    getStorage.write(PrefKey.keySelectedUserDTO, Jwt.parseJwt(responseDTO.accessToken??''));
  }

  logout() {
    getStorage.write(PrefKey.keyIsLoggedIn, false);
    getStorage.write(PrefKey.keyAccessToken, '');
    getStorage.write(PrefKey.keyAccessRefreshToken, '');
    getStorage.write(PrefKey.keyLoggedUserDTO, null);
    getStorage.write(PrefKey.keySelectedUserDTO, null);
  }
}
