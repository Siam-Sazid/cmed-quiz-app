import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/registerfamilymember/bindings/register_family_member_binding.dart';
import 'package:cmed_user_app_flutter/main/home/presentation/view/home_page.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/cmed_timer_countdown.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../../../utils/color_util.dart';
import '../../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../../widget/otp/otp_field.dart';
import '../../../../../../widget/otp/style.dart';
import '../../../presentation/view/add_family_member_page.dart';
import '../../../registerfamilymember/presentation/view/register_family_member_page.dart';
import '../controller/family_member_otp_verification_code_controller.dart';

class FamilyMemebrOtpVerificationCodePage
    extends GetView<FamilyMemberOtpVerificationCodeController> {
  static String PATH = '/family_member_otp_verification_code_page';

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
                          Text('to  ${controller.phoneNumber}',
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
                                    print("Changed: $pin");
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
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('label_didnt_get_code'.tr,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  )),
                              const SizedBox(
                                width: 2,
                              ),
                              Obx(() => Visibility(
                                visible: controller.timerInitialized.isTrue,
                                child: TimerCountdown(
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
                                  controller.timerInitialized.value = false;
                                },
                                timeTextStyle: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: CMEDColor.colorRed),
                                colonsTextStyle: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: CMEDColor.colorRed),
                              ),))
                            ],
                          ),
                          const SizedBox(
                            height: 24.0,
                          ),
                          Obx(() => Visibility(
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
                                              'label_register'.tr,
                                              () => {
                                                controller.otpCheck()
                                                // Get.toNamed(ChangedPasswordPage.PATH),
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                      Obx(() {
                                        if (controller.tokenMatch.value ==
                                            'true') {
                                          if (controller.isExistingUser ==
                                              'true') {
                                            Future.delayed(Duration.zero,
                                                () async {
                                              Get.back();
                                              //Get.offAllNamed(HomePage.PATH);
                                            });
                                          } else {
                                            Future.delayed(Duration.zero,
                                                () async {
                                              Get.off(
                                                  RegisterFamilyMemberPage(),
                                                  binding:
                                                      RegisterFamilyMemberBinding(),
                                                  arguments: {
                                                    KEY_PHONE_NUMBER:
                                                        controller.phoneNumber,
                                                    KEY_HOUSEHOLD_ID: controller
                                                        .familyMemberOtpResponse
                                                        .value
                                                        .householdId,
                                                    KEY_RELATION_DTO: controller
                                                        .relationObject,
                                                  });
                                            });
                                          }
                                        } else if (controller
                                                .tokenMatch.value ==
                                            'false') {
                                          Future.delayed(Duration.zero,
                                              () async {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(SnackBar(
                                              content: Text(
                                                  'error_message_otp_dose_not_match'
                                                      .tr,
                                                  textAlign: TextAlign.center,
                                                  style: const TextStyle(
                                                      color:
                                                          CMEDColor.colorRed)),
                                            ));
                                          });
                                        }
                                        return Visibility(
                                            visible: controller.isLoading.value,
                                            child: const Center(
                                                child:
                                                    SizedBox()));
                                      }),
                                    ],
                                  ),
                                ),
                              )),
                          const SizedBox(
                            height: 16.0,
                          ),
                          Obx(() => Visibility(
                              visible: controller.isLoading.value,
                              child: const Center(
                                  child:
                                  CircularProgressIndicator(color: CMEDColor.colorGreen,)))),
                          Obx(
                            () {
                              return Visibility(
                                visible: controller.isSendOtpVisible.isTrue,
                                child: InkWell(
                                  onTap: () {
                                    controller.reSendOTP();
                                    controller.isLoading.value = true;
                                  },
                                  child: Text('label_send_the_code_again'.tr,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: CMEDColor.primaryColor,
                                        fontWeight: FontWeight.bold,
                                      )),
                                ),
                              );
                            },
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
