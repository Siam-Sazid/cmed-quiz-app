import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/controller/forgot_password_controller.dart';
import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/view/verification_code_forgot_password_page.dart';
import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/view/verification_code_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_header_with_back_without_username.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../bindings/verification_code_forgot_binding.dart';

class ForgotPasswordPage extends GetView<ForgotPasswordController> {
  static String PATH = '/forgot_password_page';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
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
                CMEDHeaderWithBackWithOutUserName(
                  'title_forgot_password'.tr,
                  onClickAction: () => {
                    debugPrint("Family member  from  Blood Pressure"),
                  },
                ),
                 Expanded(
                  child: Form(
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 24,
                        ),
                        Text('label_forgot_password'.tr,
                            style: const TextStyle(
                              fontSize: 18,
                              color: CMEDColor.primaryColor,
                              fontWeight: FontWeight.bold,
                            )),
                        const SizedBox(
                          height: 16,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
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
                                  'label_input_your_phone_number_or_emil_id'.tr,
                                  style: CMEDTextUtils.inputTextLabelStyle,
                                ),
                              ),
                              CMEDTextField('label_phone_num_email_id'.tr,
                                textEditingController: controller.phoneNumController,),
                              const SizedBox(
                                height: 16,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 8.0, horizontal: 12.0),
                          child: Stack(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: CMEDWhiteElevatedButton(
                                      'label_get_otp'.tr,
                                          () => {
                                        controller.getOtp(),

                                        //
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              Obx(() {
                                if (controller.isSuccess.value) {
                                  Future.delayed(Duration.zero, () async {
                                    Get.off(VerificationCodeForgotPage(),
                                        binding: VerificationCodeForgotBinding(),arguments: {
                                          "phoneNumber":controller.phoneNumController,
                                        });
                                  });
                                }
                                return Visibility(
                                    visible: controller.isLoading.value,
                                    child: const Center(
                                        child: CircularProgressIndicator(color: CMEDColor.colorGreen,)));
                              }),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],

            ),
          ),
        ),
      ),
    );
  }
}
