import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/auth/signup/presentation/view/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../utils/toast_utils.dart';

class ResetPasswordController extends IBaseController {
  final IBaseRepository repository;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController newPasswordController;
  var newPassword = '';

  late TextEditingController confirmNewPasswordController;
  var confirmNewPassword = '';

  var isCurrentPasswordHidden = true.obs;
  var isNewPasswordHidden = true.obs;
  var isConfirmNewPasswordHidden = true.obs;

 var phoneNumber;
 var token;
  dynamic argumentData = Get.arguments;
  ResetPasswordController({required this.repository});

  @override
  onInit(){
    super.onInit();
    newPasswordController = TextEditingController(text: '');
    confirmNewPasswordController = TextEditingController(text: '');
    phoneNumber =argumentData['phoneNumber'];
    token =argumentData['token'];
  }

  resetPassword(){
    if(!isLoading.value) {
      final isValid = formKey.currentState?.validate() ?? false;
      if (!isValid) return;
      formKey.currentState?.save();
      isLoading.value = true;

      repository.sendData(AllUrl.resetPassword(confirmNewPasswordController.value.text,token,phoneNumber.value.text), null).then((value) => {
        if(value != null && value is bool && value == true ){
          isSuccess.value = value,
          CMEDToastUtils.showSuccessToast('message_password_change_success'.tr),
          Get.back(),
        } else {
          isSuccess.value = false,
          CMEDToastUtils.showErrorToast('message_password_change_fail'.tr),
        },
        isLoading.value = false,
      });
    }
  }

  String? validatePassword(String value) {
    if (value.length < 6) {
      return 'error_message_invalid_password'.tr;
    }
    return null;
  }

  String? validateNewPassword(String value) {
    if (value.length < 6) {
      return 'error_message_invalid_password'.tr;
    }
    return null;
  }

  String? validateConfirmPassword(String value) {
    if (value.length < 6) {
      return 'error_message_invalid_password'.tr;
    }
    if(newPasswordController.value.text != confirmNewPasswordController.value.text ){
      return 'error_message_password_confirm_password_does_not_match'.tr;
    }
    return null;
  }

}