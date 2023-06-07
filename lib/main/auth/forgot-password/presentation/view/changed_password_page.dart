import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_header_with_back_without_username.dart';
import '../../../../../widget/cmed_password_field.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../controller/changed_password_controller.dart';

class ChangedPasswordPage extends GetView<ChangedPasswordController> {
  static String PATH = '/changed_password_page';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        body: SafeArea(
          child: Form(
            key: controller.formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Stack(
              children: [
                Column(
                  children: [
                    CMEDHeaderWithBackWithOutUserName(
                      'label_change_password'.tr,
                      onClickAction: () => {},
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          const SizedBox(
                            height: 16,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2.0),
                            child: Text(
                              'label_current_password'.tr,
                              style: CMEDTextUtils.inputTextLabelStyle,
                            ),
                          ),
                          Obx(() =>CMEDPasswordField(
                            'label_current_password'.tr,
                            textEditingController: controller.currentPasswordController,
                            isPasswordHidden: controller.isCurrentPasswordHidden.value,
                            onSaved: (value) {
                              controller.currentPassword = value;
                            },
                            onValidator: (value) {
                              return controller.validatePassword(value);
                            },
                            suffixIcon: const Icon(
                              Icons.visibility_off,
                              color: CMEDColor.primaryColor,
                            ),
                            showHidePassword: () => {
                              controller.isCurrentPasswordHidden.value = !controller.isCurrentPasswordHidden.value,
                            },
                          )),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          const SizedBox(
                            height: 4,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2.0),
                            child: Text(
                              'label_new_password'.tr,
                              style: CMEDTextUtils.inputTextLabelStyle,
                            ),
                          ),
                          Obx(() => CMEDPasswordField('label_new_password'.tr, textEditingController: controller.newPasswordController, onSaved: (value) {
                            controller.newPassword = value;
                          }, onValidator: (value) {
                            return controller.validateNewPassword(value);
                          },
                          suffixIcon: const Icon(
                            Icons.visibility_off,
                            color: CMEDColor.primaryColor,
                          ),
                          showHidePassword: () => {
                            controller.isNewPasswordHidden.value = !controller.isNewPasswordHidden.value,
                          },
                            isPasswordHidden: controller.isNewPasswordHidden.value,
                          ))
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          const SizedBox(
                            height: 8,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2.0),
                            child: Text(
                              'label_confirm_password'.tr,
                              style: CMEDTextUtils.inputTextLabelStyle,
                            ),
                          ),
                          Obx(() => CMEDPasswordField(
                            'label_confirm_password'.tr,
                            textEditingController: controller.confirmNewPasswordController,
                            onSaved: (value) {
                              controller.confirmNewPassword = value;
                            },
                            onValidator: (value) {
                              return controller.validateConfirmPassword(value);
                            },
                            suffixIcon: const Icon(
                              Icons.visibility_off,
                              color: CMEDColor.primaryColor,
                            ),
                            showHidePassword: () => {
                              controller.isConfirmNewPasswordHidden.value = !controller.isConfirmNewPasswordHidden.value,
                            },
                            isPasswordHidden: controller.isConfirmNewPasswordHidden.value,
                          )),
                          const SizedBox(
                            height: 16,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: CMEDWhiteElevatedButton(
                              'label_save'.tr,
                              () => {controller.changePassword()},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Obx(() => Visibility(visible: controller.isLoading.value, child: const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,)))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
