import 'dart:ffi';

import 'package:cmed_user_app_flutter/main/auth/signup/domain/sign_up_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../utils/toast_utils.dart';

class SignUpController extends IBaseController {

  final IBaseRepository repository ;
  var signUpDto = SignUpDTO().obs;

  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();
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
  late TextEditingController yearController;
  late TextEditingController monthController;
  late TextEditingController dayController;
  SignUpDTO? signUpDTO;
  var userId = '';
  var password = '';
  var firstName = '';
  var lastName = '';
  var  diabetic ;
  var  gender ;
  var  bloodGroup ;
  var  hypertesive ;
  var birthdate;
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  SignUpController({required this.repository});

  @override
  void onInit(){
    super.onInit();
    phoneNumController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    diabeticController = TextEditingController();
    dobController = TextEditingController();
    yearController = TextEditingController();
    monthController = TextEditingController();
    dayController = TextEditingController();

  }

  getOtp() {

    signUpDTO = SignUpDTO(
      phone: phoneNumController.text.trim(),
      password:  passwordController.text.trim() ,
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      birthday: 157838713600,
      gender: gender,
      bloodGroup: bloodGroup,
      role: "user",
      username: phoneNumController.text.trim(),


    );
    signUpDTO?.diabetic = (diabetic==1?true:false);

    if(hypertesive == 1)
      signUpDTO?.hypertesive = (hypertesive==1?true:false);

    // signUpDto.value = signUpDTO as SignUpDTO;


    if(isLoading.isTrue) return;
    final isValid = signUpFormKey.currentState!.validate();
    if(!isValid)return;
    signUpFormKey.currentState!.save();
    isLoading.value = true;
    repository.receiveData(AllUrl.getOTP(phoneNumController.text.trim())).then((value) {
      if(value != null && value is String){
        isSuccess.value = true;
      }else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;

    });
  }

  String? validatePhoneNumber(String value){
    if(!GetUtils.isPhoneNumber(value)){
      return '';
    }
    return null;
  }

  String? firstNameIsEmpty(String value){
    if(value == null|| value.isEmpty){
      return 'error_massage_for_first_name'.tr;
    }
    return null;
  }
  String? lastNameIsEmpty(String value){
    if(value == null|| value.isEmpty){
      return 'error_massage_for_last_name'.tr;
    }
    return null;
  }
  String? yearIsEmpty(String value){
    if(value == null|| value.isEmpty){
      return 'error_massage_for_Year'.tr;
    }
    return null;
  }

  String? validatePassword(String value){
    if(value.length<6){
      return 'error_message_invalid_password'.tr;
    }
    return null;
  }

  @override
  void onClose(){
    super.onClose();
    phoneNumController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
  }

}