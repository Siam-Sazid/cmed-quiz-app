import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/addfamilymemberotpverificationcode/presentation/controller/family_member_otp_verification_code_controller.dart';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/registerfamilymember/bindings/register_family_member_binding.dart';
import 'package:cmed_user_app_flutter/main/home/bindings/home_binding.dart';
import 'package:cmed_user_app_flutter/main/home/presentation/view/home_page.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/cmed_timer_countdown.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../../utils/color_util.dart';
import '../../../../../../widget/cmed_header_with_back.dart';
import '../../../../../../widget/cmed_text_field_for_otp.dart';
import '../../../../../../widget/cmed_white_elevated_button.dart';
import '../../../registerfamilymember/presentation/view/register_family_member_page.dart';

class FamilyMemebrOtpVerificationCodePage
    extends GetView<FamilyMemberOtpVerificationCodeController> {
  static String PATH = '/family_member_otp_verification_code_page';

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
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32.0),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: CMEDTextFieldForOtp(
                                  "",
                                  textEditingController: controller.otpControllerOne,
                                ),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                flex: 1,
                                child: CMEDTextFieldForOtp(
                                  "",
                                  textEditingController: controller.otpControllerTwo,
                                ),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                flex: 1,
                                child: CMEDTextFieldForOtp(
                                  "",
                                  textEditingController:
                                      controller.otpControllerThree,
                                ),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                flex: 1,
                                child: CMEDTextFieldForOtp(
                                  "",
                                  textEditingController: controller.otpControllerFour,
                                ),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                flex: 1,
                                child: CMEDTextFieldForOtp(
                                  "",
                                  textEditingController: controller.otpControllerFive,
                                ),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Expanded(
                                flex: 1,
                                child: TextFormField(
                                    controller: controller.otpControllerSix,
                                    textAlignVertical: TextAlignVertical.center,
                                    keyboardType: TextInputType.number,
                                    maxLength: 1,
                                    textAlign: TextAlign.center,
                                    textInputAction: TextInputAction.done,
                                    style: const TextStyle(
                                        color: CMEDColor.textFieldTextColor,
                                        fontSize: 14),
                                    obscureText: false,
                                    decoration: const InputDecoration(
                                        counterText: "",
                                        border: InputBorder.none,
                                        hintStyle: TextStyle(
                                            color: CMEDColor.textFieldHintColor,
                                            fontSize: 14),
                                        fillColor: CMEDColor.accentBackgroundColor,
                                        filled: true)),
                              ),
                            ],
                          ),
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

                                print("Timer finished");
                                controller.isSendOtpVisible.value == true;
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
                        Padding(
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
                                if (controller.tokenMatch.value == 'true') {
                                  if(controller.isExistingUser =='true'){
                                    Future.delayed(Duration.zero, () async {
                                      Get.off(HomePage(),
                                          binding: HomeBinding(),);

                                    });
                                  }
                                  else{
                                    Future.delayed(Duration.zero, () async {
                                      Get.off(RegisterFamilyMemberPage(),
                                          binding: RegisterFamilyMemberBinding(),arguments: {
                                            "phoneNumber":controller.phoneNumber,
                                            "houseHoldId": controller.houseHoldId,
                                          });

                                    });
                                  }
                                } else if (controller.tokenMatch.value == 'false') {
                                  Future.delayed(Duration.zero, () async {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                      content: Text('otp not matched',
                                          textAlign: TextAlign.center,
                                          style:
                                              TextStyle(color: CMEDColor.colorRed)),
                                    ));
                                  });
                                }
                                return Visibility(
                                    visible: controller.isLoading.value,
                                    child: const Center(
                                        child: CircularProgressIndicator()));
                              }),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 16.0,
                        ),
                        Obx(() {
                          return Visibility(
                            visible: controller.isSendOtpVisible.value,
                            child: InkWell(
                              onTap: () {
                                controller.reSendOTP();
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
    );
  }
}
