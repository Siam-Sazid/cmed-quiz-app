import 'package:cmed_user_app_flutter/main/auth/signup/data/sign_up_repository.dart';
import 'package:cmed_user_app_flutter/main/auth/signup/domain/sign_up_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class SignUpController extends IBaseController {
  final IBaseRepository repository ;


  late TextEditingController phoneNumController ;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController dobController;
  late TextEditingController ymdController;
  late TextEditingController genderController;
  late TextEditingController bloodGroupController;
  late TextEditingController diabeticController;
  late TextEditingController hypertesiveController;
  SignUpDTO? signUpDTO;
  var isPasswordHidden = true.obs;
  SignUpController({required this.repository});

  @override
  void onInit(){
    super.onInit();
    phoneNumController = TextEditingController();
    passwordController = TextEditingController();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();


  }

  signUp() {
    signUpDTO = SignUpDTO(
      phone: phoneNumController.text.trim(),
      password:  passwordController.text.trim() ,
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
    );
    if(isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getOTP(phoneNumController.text.trim())).then((value) {
      if(value != null && value is Response){
        isSuccess.value = true;
      }else {
        isSuccess.value = false;
      }
      isLoading.value = false;

    });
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

}