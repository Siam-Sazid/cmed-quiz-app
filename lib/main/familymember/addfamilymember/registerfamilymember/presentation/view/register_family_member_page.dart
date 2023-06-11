import 'package:cmed_user_app_flutter/main/home/bindings/home_binding.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/widget/cmed_birth_date_picker.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/cmed_radio_button.dart';
import 'package:cmed_user_app_flutter/widget/marquee_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import '../../../../../../prefkey/pref_key.dart';
import '../../../../../../utils/color_util.dart';
import '../../../../../../utils/url_utils.dart';
import '../../../../../../widget/cmed_checkbox.dart';
import '../../../../../../widget/cmed_dropdown_item_view.dart';
import '../../../../../../widget/cmed_text_field.dart';
import '../../../../../../widget/cmed_text_field_read_only.dart';
import '../../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../../widget/dialog/cmed_dropdown_dialog.dart';
import '../../../../../home/presentation/view/home_page.dart';
import '../../../../../sidemenu/menu_dashboard_page.dart';
import '../controller/register_family_member_controller.dart';

class RegisterFamilyMemberPage extends GetView<RegisterFamilyMemberController> {
  static String PATH = '/register_family_member_page';

  RegisterFamilyMemberPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // return GestureDetector(
    //   onTap: (){
    //     FocusScope.of(context).requestFocus(FocusNode());
    //   },
    //   child:

      return  Scaffold(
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
                CMEDHeaderWithBackWithOutUserName('Register Family Member'),
                const SizedBox(
                  height: 16,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Form(
                      key: controller.registerFamilyMemberFormKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                            child: CMEDTextFieldReadOnly(controller.phoneNumber),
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
                              },
                            ),
                          ),
                          const SizedBox(
                            height: 16.0,
                          ),

                          Obx(() => Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                child: CMEDDropdownItemView((getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? controller.gender.value.labelEn : controller.gender.value.labelBn) ?? 'label_gender'.tr, () {
                                  CMEDDropdownDialog.showDropdownListDialog('label_gender'.tr, controller.genderList, controller.gender.value, onItemSelected: (MasterDataDTO data) {
                                    controller.gender.value = data;
                                  });
                                }),
                              )),
                          const SizedBox(
                            height: 16.0,
                          ),

                          Obx(() => Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                child: CMEDDropdownItemView((getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? controller.bloodGroup.value.labelEn : controller.bloodGroup.value.labelBn) ?? 'label_blood_group'.tr, () {
                                  CMEDDropdownDialog.showDropdownListDialog('label_blood_group'.tr, controller.bloodGroupList!, controller.bloodGroup.value, onItemSelected: (MasterDataDTO data) {
                                    controller.bloodGroup.value = data;
                                    debugPrint("value: ${data.value}");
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
                                   Expanded(
                                    flex: 8,
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: MarqueeWidget(
                                        direction: Axis.horizontal,
                                        child: Text('label_do_you_have_diabetes'.tr,
                                            maxLines: 1,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: CMEDColor.blackColor,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 7,
                                    child: CMEDRadioButton(
                                      textEditingController: controller.diabeticController,
                                      (data) {
                                        debugPrint("data:$data");
                                        controller.diabetic = data.value;
                                      },
                                      [MasterDataDTO(labelEn: "Yes", labelBn: "হ্যা", value: 1), MasterDataDTO(labelEn: "No", labelBn: "না", value: 0)],
                                      isHorizontal: true,
                                      selectedItemPosition: 1,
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
                                   Expanded(
                                    flex: 8,
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: MarqueeWidget(
                                        direction: Axis.horizontal,
                                        child: Text('label_are_you_hypertensive'.tr,
                                            maxLines: 1,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: CMEDColor.blackColor,
                                              fontWeight: FontWeight.w600,
                                            )),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 7,
                                    child: CMEDRadioButton(
                                      (data) {
                                        debugPrint("data:$data");
                                        controller.hypertensive = data.value;
                                      },
                                      [MasterDataDTO(labelEn: "Yes", labelBn: "হ্যা", value: 1), MasterDataDTO(labelEn: "No", labelBn: "না", value: 0)],
                                      isHorizontal: true,
                                      selectedItemPosition: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding:
                            const EdgeInsets.fromLTRB(4.0, 0.0, 8.0, 0.0),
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
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                            child: InkWell(
                              onTap: () {
                                UrlUtils.launchURL(
                                    UrlUtils.TERM_CONDITION_AND_POLICY_URL);
                              },
                              child: Html(
                                data: 'label_agree_to_terms_and_conditions'.tr,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                            child: InkWell(
                              onTap: () {
                                UrlUtils.launchURL(
                                    UrlUtils.TERM_CONDITION_AND_POLICY_URL);
                              },
                              child: Html(
                                data: 'label_subject_to_privacy_policy'.tr,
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
                                Obx(() => Row(
                                      children: [
                                        Expanded(
                                          child: CMEDWhiteElevatedButton(
                                            'label_register'.tr,
                                            () => {
                                              controller.registerFamilyMember(),
                                            },
                                            isEnable: controller.isTermConditionAccepted.value,
                                          ),
                                        ),
                                      ],
                                    )),
                                Obx(() {
                                  if (controller.isSuccess.value) {
                                    Future.delayed(Duration.zero, () async {
                                      Get.back();
                                      //Get.offAllNamed(HomePage.PATH);
                                    });
                                  }
                                  return Visibility(visible: controller.isLoading.value, child: const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,)));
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
      // ),
    );
  }
}
