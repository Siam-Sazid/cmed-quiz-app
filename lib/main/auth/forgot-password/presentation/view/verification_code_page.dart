import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/controller/verification_code_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import 'changed_password_page.dart';

class VerificationCodePage extends GetView<VerificationCodeController> {
  static String PATH = '/verification_code_page';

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

                const Text("to 01625264703",
                    style: TextStyle(
                      fontSize: 14,
                      color: CMEDColor.blackColor,
                      fontWeight: FontWeight.bold,
                    )),

                const SizedBox(
                  height: 32.0,
                ),

                SvgPicture.asset(
                    "assets/images/icon_mobile.svg"),
                const SizedBox(
                  height: 24.0,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 88.0),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: CMEDTextField(""),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                        flex: 1,
                        child: CMEDTextField(""),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                        flex: 1,
                        child: CMEDTextField(""),
                      ),
                     const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                        flex: 1,
                        child: CMEDTextField(""),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                   height: 16.0,
                 ),
                const Text("Didn’t get the code? 05:00",
                    style: TextStyle(
                      fontSize: 14,
                      color: CMEDColor.blackColor,
                      fontWeight: FontWeight.bold,
                    )),

                const SizedBox(
                  height: 24.0,
                ),

                 Padding(
                  padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: CMEDWhiteElevatedButton(
                          'label_verify'.tr,
                              () => {
                            Get.toNamed(ChangedPasswordPage.PATH),
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 16.0,
                ),
                 Text('label_send_the_code_again'.tr,
                    style: const TextStyle(
                      fontSize: 14,
                      color: CMEDColor.primaryColor,
                      fontWeight: FontWeight.bold,
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}