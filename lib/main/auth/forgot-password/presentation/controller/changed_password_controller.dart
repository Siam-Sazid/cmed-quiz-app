import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../utils/toast_utils.dart';

class ChangedPasswordController extends IBaseController {
  final IBaseRepository repository;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController currentPasswordController;
  var currentPassword = '';

  late TextEditingController newPasswordController;
  var newPassword = '';

  late TextEditingController confirmNewPasswordController;
  var confirmNewPassword = '';

  var isCurrentPasswordHidden = true.obs;
  var isNewPasswordHidden = true.obs;
  var isConfirmNewPasswordHidden = true.obs;



  ChangedPasswordController({required this.repository});

  @override
  onInit(){
    super.onInit();
    currentPasswordController = TextEditingController(text: '');
    newPasswordController = TextEditingController(text: '');
    confirmNewPasswordController = TextEditingController(text: '');
  }

  changePassword(){

    if(!isLoading.value) {
      final isValid = formKey.currentState?.validate() ?? false;
      if (!isValid) return;
      formKey.currentState?.save();
      if(newPassword != confirmNewPassword)return;
      isLoading.value = true;
      repository.sendData(AllUrl.changePassword(currentPasswordController.value.text, confirmNewPasswordController.value.text), null).then((value) => {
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

  @override
  void onClose() {
    super.onClose();
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
  }

}