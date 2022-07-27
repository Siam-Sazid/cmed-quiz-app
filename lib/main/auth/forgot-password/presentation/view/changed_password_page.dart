import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/controller/forgot_password_controller.dart';
import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/view/verification_code_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../controller/changed_password_controller.dart';

class ChangedPasswordPage extends GetView<ChangedPasswordController> {
  static String PATH = '/changed_password_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/background.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 24,
              ),
              Text('label_change_password'.tr,
                  style: const TextStyle(
                    fontSize: 18,
                    color: CMEDColor.primaryColor,
                    fontWeight: FontWeight.bold,
                  )),
              const SizedBox(
                height: 16,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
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
                    CMEDTextField('label_new_password'.tr),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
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
                    CMEDTextField('label_confirm_password'.tr),
                    const SizedBox(
                      height: 16,
                    ),
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_save'.tr,
                        () => {
                         Get.toNamed(VerificationCodePage.PATH),
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
