import 'package:cmed_user_app_flutter/main/auth/forgot-password/bindings/verification_code_binding.dart';
import 'package:cmed_user_app_flutter/main/auth/signup/presentation/controller/sign_up_controller.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/widget/cmed_birth_date_picker.dart';
import 'package:cmed_user_app_flutter/widget/cmed_dropdown_item_view.dart';
import 'package:cmed_user_app_flutter/widget/cmed_password_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_radio_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../widget/cmed_checkbox.dart';
import '../../../../../widget/cmed_header_with_back_without_username.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/dialog/cmed_dropdown_dialog.dart';
import '../../../forgot-password/presentation/view/verification_code_page.dart';

class SignUpPage extends GetView<SignUpController> {
  static String PATH = '/sign_up_page';

  SignUpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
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
                    'title_sign_up'.tr,
                    onClickAction: () => {
                      debugPrint("Family member  from  Blood Pressure"),
                    },
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Form(
                        key: controller.signUpFormKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 16.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                              child: Container(
                                color: CMEDColor.accentBackgroundColor,
                                height: 48,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Image.asset(
                                        // width: 48.0,
                                        "assets/images/bd.png",
                                      ),
                                    ),
                                    Expanded(
                                      flex: 7,
                                      child: SizedBox(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            TextFormField(
                                              textAlign: TextAlign.start,
                                              controller: controller.phoneNumController,
                                              textAlignVertical: TextAlignVertical.center,
                                              keyboardType: TextInputType.number,
                                              maxLength: 11,
                                              style: const TextStyle(color: CMEDColor.textFieldTextColor, fontSize: 14),
                                              obscureText: false,
                                              decoration: const InputDecoration(
                                                  hintText: "Contact Number",
                                                  border: InputBorder.none,
                                                  counterText: "",
                                                  prefixIcon: Icon(
                                                    Icons.arrow_drop_down_outlined,
                                                    color: CMEDColor.primaryColor,
                                                  ),
                                                  hintStyle: TextStyle(color: CMEDColor.textFieldHintColor, fontSize: 14),
                                                  fillColor: CMEDColor.accentBackgroundColor,
                                                  filled: true),
                                              onSaved: (value) {
                                                controller.userId = value!;
                                              },
                                              // validator: (value) {
                                              //   return controller
                                              //       .validatePhoneNumber(value!);
                                              // },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 10.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                              child: CMEDPasswordField(
                                textEditingController: controller.passwordController,
                                isPasswordHidden: controller.isPasswordHidden.value,
                                'label_password'.tr,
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
                                  controller.isPasswordHidden.value = !controller.isPasswordHidden.value,
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 5.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                              child: CMEDPasswordField(
                                textEditingController: controller.confirmPasswordController,
                                isPasswordHidden: controller.isConfirmPasswordHidden.value,
                                'label_confirm_password'.tr,
                                suffixIcon: const Icon(
                                  Icons.visibility_off,
                                  color: CMEDColor.primaryColor,
                                ),
                                onSaved: (value) {
                                  controller.password = value!;
                                },
                                onValidator: (value) {
                                  if (controller.passwordController.text != controller.confirmPasswordController.text) {
                                    return "Password not match";
                                  }
                                  return controller.validatePassword(value!);
                                },
                                showHidePassword: () => {
                                  controller.isConfirmPasswordHidden.value = !controller.isConfirmPasswordHidden.value,
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 5.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                              child: CMEDTextField(
                                textEditingController: controller.firstNameController,
                                'label_first_name'.tr,
                                onSaved: (value) {
                                  controller.firstName = value!;
                                },
                                onValidator: (value) {
                                  return controller.firstNameIsEmpty(value!);
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 5.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                              child: CMEDTextField(
                                textEditingController: controller.lastNameController,
                                'label_last_name'.tr,
                                onSaved: (value) {
                                  controller.lastName = value!;
                                },
                                onValidator: (value) {
                                  return controller.lastNameIsEmpty(value!);
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 12.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                              child: CMEDBirthDatePicker(
                                hint: 'label_date_of_birth'.tr,
                                onDateSelect: (DateTime date) {
                                  controller.birthDate = date;
                                  debugPrint("onDateSelect:$date");
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 16.0,
                            ),

                            Obx(() => Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                  child: CMEDDropdownItemView(controller.gender.value.labelEn ?? 'label_gender'.tr, () {
                                    CMEDDropdownDialog.showDropdownListDialog('label_gender'.tr, controller.genderList, controller.gender.value, onItemSelected: (MasterDataDTO data) {
                                      controller.setSelectedGender(data);
                                    });
                                  }),
                                )),
                            const SizedBox(
                              height: 16.0,
                            ),

                            Obx(() => Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                  child: CMEDDropdownItemView(controller.bloodGroup.value.labelEn ?? 'label_blood_group'.tr, () {
                                    CMEDDropdownDialog.showDropdownListDialog('label_blood_group'.tr, controller.bloodGroupList, controller.bloodGroup.value, onItemSelected: (MasterDataDTO data) {
                                      controller.setSelectedBloodGroup(data);
                                    });
                                  }),
                                )),

                            const SizedBox(
                              height: 12.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 0.0),
                              child: Card(
                                color: CMEDColor.accentBackgroundColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(2.0),
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      flex: 8,
                                      child:  Padding(
                                        padding: EdgeInsets.all(12.0),
                                        child: Text("Do you have diabetes?*",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: CMEDColor.blackColor,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ),
                                    ),

                                    Expanded(
                                      flex: 7,
                                      child: Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: CMEDRadioButton(
                                          textEditingController: controller.diabeticController,
                                          (data) {
                                            debugPrint("data:$data");
                                            controller.diabetic = data.value;
                                          },
                                          [MasterDataDTO(labelEn: "Yes", value: 1), MasterDataDTO(labelEn: "No", value: 0)],
                                          isHorizontal: true,
                                          selectedItemPosition: 1,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 8.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8.0, 0.0, 8.0, 0.0),
                              child: Card(
                                color: CMEDColor.accentBackgroundColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(2.0),
                                ),
                                child: Row(
                                  children: [
                                  const Expanded(
                                      flex:8,
                                      child:  Padding(
                                        padding: EdgeInsets.all(12.0),
                                        child: Text("Are you hypertensive?",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: CMEDColor.blackColor,
                                              fontWeight: FontWeight.bold,
                                            )),
                                      ),
                                    ),

                                    Expanded(
                                      flex: 7,
                                      child: Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: CMEDRadioButton(
                                          (data) {
                                            debugPrint("data:$data");
                                            controller.hypertensive = data.value;
                                          },
                                          [MasterDataDTO(labelEn: "Yes", value: 1), MasterDataDTO(labelEn: "No", value: 0)],
                                          isHorizontal: true,
                                          selectedItemPosition: 1,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                              child: CMEDCheckbox(
                                false,
                                label: 'label_agree_to_term_condition'.tr,
                                textColor: CMEDColor.primaryColor,
                                textSize: 16,
                              ),
                            ),
                            const SizedBox(
                              height: 16.0,
                            ),
                            // Row(
                            //   children: [
                            //     Column(
                            //       children: [
                            //         const Text(
                            //           "By proceeding, you acknowledge that you have read and agree to the",
                            //           style: TextStyle(
                            //               color: CMEDColor.blackColor, fontSize: 14.0),
                            //           maxLines: 2,
                            //         ),
                            //         const Text(
                            //           " Terms and Conditions",
                            //           style: TextStyle(
                            //             color: CMEDColor.primaryColor,
                            //             fontSize: 14.0,
                            //             fontWeight: FontWeight.bold,
                            //           ),
                            //         ),
                            //       ],
                            //     ),
                            //   ],
                            // ),

                            Padding(
                              padding: const EdgeInsets.fromLTRB(20.0, 0.0, 32.0, 0.0),
                              child: RichText(
                                text: const TextSpan(
                                  text: 'By proceeding, you acknowledge that you have read and agree to the ',
                                  style: TextStyle(
                                    color: CMEDColor.blackColor,
                                    fontSize: 16.0,
                                  ),
                                  /*defining default style is optional */
                                  children: <TextSpan>[
                                    TextSpan(text: 'Terms and Conditions', style: TextStyle(fontWeight: FontWeight.bold, color: CMEDColor.primaryColor, fontSize: 16.0)),
                                    // TextSpan(
                                    //     text: ' colorful',
                                    //     style: TextStyle(color: Colors.lightGreenAccent)),
                                    // TextSpan(
                                    //     text: ' large',
                                    //     style: TextStyle(color: Colors.cyanAccent, fontSize: 40)),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 24.0,
                            ),

                            Center(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(20.0, 0.0, 48.0, 0.0),
                                child: RichText(
                                  text: const TextSpan(
                                    text: 'Use of CMED service is subject to the ',
                                    style: TextStyle(
                                      color: CMEDColor.blackColor,
                                      fontSize: 16.0,
                                    ),
                                    /*defining default style is optional */
                                    children: <TextSpan>[
                                      TextSpan(text: 'Privacy policy', style: TextStyle(fontWeight: FontWeight.bold, color: CMEDColor.primaryColor, fontSize: 16.0)),
                                      // TextSpan(
                                      //     text: ' colorful',
                                      //     style: TextStyle(color: Colors.lightGreenAccent)),
                                      // TextSpan(
                                      //     text: ' large',
                                      //     style: TextStyle(color: Colors.cyanAccent, fontSize: 40)),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 32.0,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                              child: Stack(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: CMEDWhiteElevatedButton(
                                          'title_sign_up'.tr,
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
                                        Get.off(VerificationCodePage(), binding: VerificationCodeBinding(), arguments: {
                                          "signUpDTO": controller.signUpDTO,
                                          "phoneNumber": controller.phoneNumController,
                                        });
                                      });
                                    }
                                    return Visibility(visible: controller.isLoading.value, child: const Center(child: CircularProgressIndicator()));
                                  }),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 32.0,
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
        ));
  }
}
