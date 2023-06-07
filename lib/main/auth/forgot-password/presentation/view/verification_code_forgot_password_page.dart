import 'package:cmed_user_app_flutter/main/auth/forgot-password/bindings/reset_password_binding.dart';
import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/controller/verification_code_forgot_controller.dart';
import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/view/reset_password_page.dart';
import 'package:cmed_user_app_flutter/widget/cmed_timer_countdown.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../widget/cmed_header_with_back_without_username.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/otp/otp_field.dart';
import '../../../../../widget/otp/style.dart';

class VerificationCodeForgotPage
    extends GetView<VerificationCodeForgotController> {
  static String PATH = '/verification_code_forgot_page';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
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
                  'label_verification'.tr,
                  onClickAction: () => {
                    debugPrint("Family member  from  Blood Pressure"),
                  },
                ),
                Expanded(
                  child: Form(
                    key: controller.otpVerificationFormKey,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 24,
                          ),
                          Text('label_enter_your_verification_code'.tr,
                              style: const TextStyle(
                                fontSize: 18,
                                color: CMEDColor.primaryColor,
                                fontWeight: FontWeight.bold,
                              )),
                          const SizedBox(
                            height: 16,
                          ),
                          Text('label_we_sent_a_verification_code'.tr,
                              style: const TextStyle(
                                fontSize: 14,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              )),
                          Text('to ' + controller.phoneNumber.text,
                              style: const TextStyle(
                                fontSize: 14,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              )),
                          const SizedBox(
                            height: 32.0,
                          ),
                          SvgPicture.asset("assets/images/icon_mobile.svg"),
                          const SizedBox(
                            height: 24.0,
                          ),
                          Row(
                            children: [
                              OTPTextField(
                                  // controller: controller.otpController,
                                  length: 6,
                                  width: MediaQuery.of(context).size.width,
                                  textFieldAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  fieldWidth: 45,
                                  fieldStyle: FieldStyle.box,
                                  outlineBorderRadius: 4,
                                  style: const TextStyle(
                                      color: CMEDColor.textFieldTextColor,
                                      fontSize: 14),
                                  onChanged: (pin) {
                                    controller.otp = pin;
                                    if (controller.otp.length == 6) {
                                      controller.isButtonVisible.value = true;
                                    } else {
                                      controller.isButtonVisible.value = false;
                                    }
                                  },
                                  onCompleted: (pin) {
                                    controller.isButtonVisible.value = true;
                                  }),
                            ],
                          ),
                          const SizedBox(
                            height: 16.0,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            //Center Row contents vertically,
                            children: [
                              const Text("Didn’t get the code?",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  )),
                              const SizedBox(
                                width: 2,
                              ),
                              TimerCountdown(
                                format: CountDownTimerFormat.minutesSeconds,
                                endTime: DateTime.now().add(
                                  const Duration(
                                    minutes: 5,
                                    seconds: 00,
                                  ),
                                ),
                                onEnd: () {
                                  Duration.zero;
                                  controller.isSendOtpVisible.value = true;
                                },
                                timeTextStyle: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: CMEDColor.colorRed),
                                colonsTextStyle: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: CMEDColor.colorRed),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 24.0,
                          ),
                          Obx(
                            () => Visibility(
                              visible: controller.isButtonVisible.value,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8.0, horizontal: 12.0),
                                child: Stack(
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: CMEDWhiteElevatedButton(
                                            'label_verify'.tr,
                                            () => {
                                              controller.otpVerify(),
                                              // Get.toNamed(ChangedPasswordPage.PATH),
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                    Obx(() {
                                      if (controller.isSuccess.value) {
                                        Future.delayed(Duration.zero, () async {
                                          Get.off(ResetPasswordPage(),
                                              binding: ResetPasswordBinding(),
                                              arguments: {
                                                "phoneNumber":
                                                    controller.phoneNumber,
                                                "token": controller.otp,
                                              });
                                        });
                                      }
                                      return Visibility(
                                          visible: controller.isLoading.value,
                                          child: const Center(
                                              child:
                                                  CircularProgressIndicator(color: CMEDColor.colorGreen,)));
                                    }),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 16.0,
                          ),
                          Obx(
                            () => Visibility(
                              visible: controller.isSendOtpVisible.value,
                              child: InkWell(
                                onTap: () {
                                  controller.getOtp();
                                },
                                child: Text('label_send_the_code_again'.tr,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: CMEDColor.primaryColor,
                                      fontWeight: FontWeight.bold,
                                    )),
                              ),
                            ),
                          ),
                        ],
                      ),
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
