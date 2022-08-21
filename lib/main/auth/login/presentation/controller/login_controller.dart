import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/login_response_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jwt_decode/jwt_decode.dart';
import '../../../../../prefkey/pref_key.dart';
import '../../domain/dto/user_dto.dart';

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
    nameController = TextEditingController(text: '01450067008');
    passwordController = TextEditingController(text: '01450067008');
  }


  String? validatePhoneNumber(String value) {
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
    getStorage.write(PrefKey.keyRefreshToken, responseDTO.refreshToken);
    LoggedUserDTO? loggedUserDTO = LoggedUserDTO.fromJson(Jwt.parseJwt(responseDTO.accessToken??''));
    loggedUserDTO.loggedUserProfile = responseDTO.loggedUserProfile;
    getStorage.write(PrefKey.keyLoggedUserDTO, loggedUserDTO.toJson());
    getStorage.write(PrefKey.keySelectedUserDTO, loggedUserDTO.toJson());
    if(responseDTO.loggedUserProfile!=null) {
      getStorage.write(PrefKey.keySelectedUserProfileDTO, responseDTO.loggedUserProfile?.toJson());
    }
  }

  void _resetPreferenceData() {
    getStorage.write(PrefKey.keyIsLoggedIn, false);
    getStorage.write(PrefKey.keyAccessToken, '');
    getStorage.write(PrefKey.keyRefreshToken, '');
    getStorage.write(PrefKey.keyLoggedUserDTO, null);
    getStorage.write(PrefKey.keySelectedUserDTO, null);
    getStorage.write(PrefKey.keySelectedUserProfileDTO, null);
  }



 @override
  void onClose(){
    super.onClose();
    nameController.dispose();
    passwordController.dispose();
 }
}
