import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/login_response_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decode/jwt_decode.dart';
import '../../../../../prefkey/pref_key.dart';

class LoginController extends IBaseController {
  final IBaseRepository repository;

  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  late TextEditingController nameController ;
  late TextEditingController passwordController;
   var userId = '';
   var password = '';
   var isPasswordHidden = true.obs;


  LoginController({required this.repository});

  @override
  void onInit(){
    super.onInit();
    nameController = TextEditingController();
    passwordController = TextEditingController();
  }


  String? validatePhoneNumber(String value){
    if(!GetUtils.isPhoneNumber(value)){
      return 'error_message_invalid_phone'.tr;
    }
    return null;
  }

  String? validatePassword(String value){
    if(value.length<6){
      return 'error_message_invalid_password'.tr;
    }
    return null;
  }


  doLogin() {
    if(isLoading.isTrue) return;
    final isValid = loginFormKey.currentState!.validate();
    if(!isValid)return;
    loginFormKey.currentState!.save();

    isLoading.value = true;
    repository.receiveData(AllUrl.getLoginUrl(nameController.text.trim(),passwordController.text.trim())).then((value) {
      if(value != null && value is LoginResponseDTO){
        _setPreferenceData(value);
        isSuccess.value = true;
      }else {
        isSuccess.value = false;
      }
      isLoading.value = false;
    });
  }


  void _setPreferenceData(LoginResponseDTO responseDTO){
    getStorage.write(PrefKey.keyIsLoggedIn, true);
    getStorage.write(PrefKey.keyAccessToken, responseDTO.accessToken);
    getStorage.write(PrefKey.keyAccessRefreshToken, responseDTO.refreshToken);
    getStorage.write(PrefKey.keyLoggedUserDTO, Jwt.parseJwt(responseDTO.accessToken??''));
    getStorage.write(PrefKey.keySelectedUserDTO, Jwt.parseJwt(responseDTO.accessToken??''));
  }

  void _resetPreferenceData() {
    getStorage.write(PrefKey.keyIsLoggedIn, false);
    getStorage.write(PrefKey.keyAccessToken, '');
    getStorage.write(PrefKey.keyAccessRefreshToken, '');
    getStorage.write(PrefKey.keyLoggedUserDTO, null);
    getStorage.write(PrefKey.keySelectedUserDTO, null);
  }



 @override
  void onClose(){
    super.onClose();
    nameController.dispose();
    passwordController.dispose();
 }
}
