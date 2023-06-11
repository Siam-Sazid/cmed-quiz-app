import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/widget/cmed_password_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../utils/url_utils.dart';
import '../../../../../widget/cmed_checkbox.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../contact/presentation/view/contact_cmed_page.dart';
import '../../../../faq/presentation/view/faq_list.dart';
import '../../../../home/presentation/view/home_page.dart';
import '../../../forgot-password/presentation/view/forgot_password_page.dart';
import '../../../signup/presentation/view/sign_up_page.dart';

class LoginPage extends GetView<LoginController> {
  static String PATH = '/login_page';

  LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: GestureDetector(
            onTap: () {
              FocusScope.of(context).requestFocus(FocusNode());
            },
            child: SafeArea(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/home_bg.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: controller.loginFormKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 32,
                        ),
                        InkWell(
                          onTap: () {
                            controller.switchLanguage();
                          },
                          child: Align(
                            alignment: Alignment.topRight,
                            child: Container(
                              padding: const EdgeInsets.only(right: 12.0),
                              width: 82,
                              child: Column(
                                children: [
                                  SvgPicture.asset(
                                    controller.isEnglishLanguage.isTrue
                                        ? "assets/images/language_off.svg"
                                        : "assets/images/language_on.svg",
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Text(
                                      controller.isEnglishLanguage.isTrue
                                          ? 'label_bangla'.tr
                                          : 'label_english'.tr,
                                      style: const TextStyle(
                                          color: CMEDColor.blackColor,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            height: 64.0,
                            controller.isEnglishLanguage.isTrue
                                ? "assets/images/logo.svg"
                                : "assets/images/logo_bn.svg",
                            alignment: Alignment.center,
                          ),
                        ),
                        const SizedBox(
                          height: 24.0,
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 12.0),
                              child: Text('label_user_id_only'.tr,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  )),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 4.0,
                        ),

                        Padding(
                          padding:
                              const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                          child: CMEDTextField(
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            textEditingController: controller.nameController,
                            'label_user_id'.tr,
                            prefixIcon: const Icon(
                              Icons.person,
                              color: CMEDColor.primaryColor,
                            ),
                            onSaved: (value) {
                              controller.userId = value!;
                            },
                            onValidator: (value) {
                              return controller.validatePhoneNumber(value!);
                            },
                          ),
                        ),

                        const SizedBox(
                          height: 16,
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 12.0),
                              child: Text('label_password_only'.tr,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  )),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 4.0,
                        ),

                        Padding(
                          padding:
                              const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                          child: CMEDPasswordField(
                            textEditingController:
                                controller.passwordController,
                            isPasswordHidden: controller.isPasswordHidden.value,
                            'label_password'.tr,
                            prefixIcon: const Icon(
                              Icons.lock,
                              color: CMEDColor.primaryColor,
                            ),
                            suffixIcon: const Icon(
                              Icons.visibility_off,
                              color: CMEDColor.primaryColor,
                            ),
                            onSaved: (value) {
                              controller.password = value!;
                            },
                            onValidator: (value) {
                              return controller.validatePassword(value!);
                            },
                            showHidePassword: () => {
                              controller.isPasswordHidden.value =
                                  !controller.isPasswordHidden.value,
                            },
                          ),
                        ),

                        Padding(
                          padding:
                              const EdgeInsets.fromLTRB(0.0, 0.0, 6.0, 0.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CMEDCheckbox(
                                controller.isTermConditionAccepted.value,
                                textColor: CMEDColor.primaryColor,
                                textSize: 14,
                                onChecked: (checked) {
                                  controller.isTermConditionAccepted.value =
                                      checked;
                                },
                              ),
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    UrlUtils.launchURL(
                                        UrlUtils.TERM_CONDITION_AND_POLICY_URL);
                                  },
                                  child: Html(
                                    data: 'label_agree_to_privacy_policy'.tr,
                                  ),
                                ),
                                /*child: TextButton(
                                child: Text('label_agree_to_privacy_policy'.tr),
                                onPressed: () {
                                  Get.toNamed(PrivacyPolicyPage.PATH);
                                },
                              )*/
                              )
                            ],
                          ),
                        ),

                        const SizedBox(
                          height: 16.0,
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
                                      'label_login'.tr,
                                      isEnable: controller
                                          .isTermConditionAccepted.value,
                                      () => {
                                        controller.doLogin(),

                                        //
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              Obx(() {
                                if (controller.isSuccess.value) {
                                  Future.delayed(Duration.zero, () async {
                                    Get.offAllNamed(HomePage.PATH);
                                    controller.isSuccess.value = false;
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

                        const SizedBox(
                          height: 16.0,
                        ),

                        InkWell(
                          onTap: () => {
                            Get.toNamed(ForgotPasswordPage.PATH),
                          },
                          child: Text(
                            'label_forgot_password'.tr,
                            style: const TextStyle(
                                color: CMEDColor.primaryColor, fontSize: 14.0),
                          ),
                        ),

                        // const Text(
                        //   "Forgot password?",
                        //   style:
                        //       TextStyle(color: CMEDColor.primaryColor, fontSize: 14.0),
                        // ),
                        const SizedBox(
                          height: 20.0,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'label_new_user'.tr,
                              style: const TextStyle(
                                  color: CMEDColor.primaryColor,
                                  fontSize: 14.0),
                            ),
                            InkWell(
                              onTap: () => {
                                Get.toNamed(SignUpPage.PATH),
                              },
                              child: Text(
                                'title_sign_up'.tr,
                                style: const TextStyle(
                                  color: CMEDColor.primaryColor,
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 24.0,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'label_powered_by'.tr,
                              style: const TextStyle(
                                color: CMEDColor.primaryColor,
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(
                              width: 8.0,
                            ),
                            SvgPicture.asset(
                              "assets/images/cmed_logo.svg",
                            ),
                          ],
                        ),

                        // const SizedBox(
                        //   height: 200.0,
                        // ),

                        Visibility(
                          visible: controller.getDeleteStatus(),
                          child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 16),
                              child: Text(
                                'label_delete_info'.tr,
                                style: const TextStyle(
                                    color: CMEDColor.colorRedText,
                                    fontWeight: FontWeight.w500),
                                textAlign: TextAlign.center,
                              )),
                        ),

                        const SizedBox(height: 16,),

                        Container(
                          alignment: Alignment.bottomCenter,
                          height: 160,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage("assets/images/login_bottom.png"),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  Get.toNamed(
                                    ContactCMEDPage.PATH,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Text('label_contact_us'.tr,
                                      style: const TextStyle(
                                          color: CMEDColor.whiteColor,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                              const Spacer(),
                              InkWell(
                                onTap: () {
                                  Get.toNamed(
                                    FaqList.PATH,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Text('label_faq'.tr,
                                      style: const TextStyle(
                                          color: CMEDColor.whiteColor,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ));
  }
}
