import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/presentation/controller/add_family_member_controller.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../prefkey/pref_key.dart';
import '../../../../../utils/color_util.dart';
import '../../../../../widget/cmed_dropdown_item_view.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_radio_button.dart';
import '../../../../../widget/cmed_text_field_for_number.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/dialog/cmed_dialog.dart';
import '../../../../../widget/dialog/cmed_dropdown_dialog.dart';
import '../../../../masterdata/utils/master_data_constant.dart';
import '../../../../sidemenu/menu_dashboard_page.dart';
import '../../otp/bindings/family_member_otp_verification_code_binding.dart';
import '../../otp/presentation/view/family_member_otp_verification_code_page.dart';


class AddFamilyMemberPage extends GetView<AddFamilyMemberController> {
  static String PATH = '/add_family_member_page';

  @override
  Widget build(BuildContext context) {
    return
      // GestureDetector(
      // onTap: (){
      //   FocusScope.of(context).requestFocus(FocusNode());
      // },
      // child:
      GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CMEDHeaderWithBack(
                  'label_add_new_member'.tr,
                  onClickAction: () => {
                    debugPrint("Family member  from  Blood Pressure"),
                  },
                ),
                const SizedBox(
                  height: 12,
                ),
                Expanded(
                  child: Form(
                    key: controller.addFamilyMemberFormKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                          child: Card(
                            shadowColor: CMEDColor.primaryColor,
                            elevation: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  const SizedBox(
                                    height: 6.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Text(
                                      'label_relationship'.tr,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: CMEDColor.blackColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4.0,
                                  ),

                                  Obx(() => Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                        child: CMEDDropdownItemView((getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? controller.relationDTO.value.labelEn : controller.relationDTO.value.labelBn) ?? 'label_select'.tr, () {
                                          CMEDDropdownDialog.showDropdownListDialog('label_relationship'.tr, controller.getRelationWithoutSelf()!, controller.relationDTO.value,
                                              onItemSelected: (MasterDataDTO data) {
                                            controller.relationDTO.value = data;
                                          });
                                        }),
                                      )),

                                  const SizedBox(
                                    height: 12.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Text(
                                      'label_has_cmed_account'.tr,
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: CMEDColor.blackColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4.0,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                    child: Container(
                                      color: CMEDColor.accentBackgroundColor,
                                      height: 48,
                                      child: CMEDRadioButton(
                                        (data) {
                                          MasterDataDTO radioItem = data;
                                          debugPrint("data:$data");
                                          controller.hasCMEDAccount.value = radioItem.value ?? 0;
                                          controller.isSelectOption.value = true;
                                        },
                                        [MasterDataDTO(labelEn: "Yes", labelBn: "হ্যা", value: 1), MasterDataDTO(labelEn: "No", labelBn: "না", value: 0)],
                                        isHorizontal: true,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 12.0,
                                  ),
                                  Obx(() => Visibility(
                                        visible: controller.isSelectOption.value,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 12),
                                          child: CMEDTextFieldForNumber(
                                            'label_phone_num'.tr,
                                            textEditingController: controller.phoneNumController,
                                            onSaved: (value) {
                                              controller.phoneNumber = value!;
                                            },
                                            onValidator: (value) {
                                              return controller.validatePhoneNumber(value!);
                                            },
                                          ),
                                        ),
                                      )),
                                  const SizedBox(
                                    height: 4.0,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                          child: Stack(
                            children: [
                              Obx(() => Visibility(
                                    visible: controller.isSelectOption.value,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: CMEDWhiteElevatedButton(
                                            'label_next'.tr,
                                            () {
                                              if(!controller.isFormValid() || controller.isLoading.isTrue) return;

                                              if(!controller.isRelationshipSelected()){
                                                CMEDToastUtils.showErrorToast('error_relationship'.tr);
                                                return;
                                              }
                                              if (controller.hasCMEDAccount.value == 0){
                                                  CMEDDialogs.showDoubleButtonDialog('register ${controller.phoneNumController.text} as a new user', centerImageUrl: 'assets/images/familymember/ic_family.svg', onPositiveButtonClick: () => {controller.getFamilyMemberOTP()});
                                                }
                                              else if (controller.hasCMEDAccount.value == 1){
                                                  controller.getUser();
                                                }
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                              Obx(() {
                                if (controller.isUserFound.value && controller.hasCMEDAccount.value == 1) {
                                  controller.isUserFound.value = false;
                                  Future.delayed(Duration.zero, () async {
                                    CMEDDialogs.showDoubleButtonDialog('${controller.memberName.toString()} ${'label_x_will_be_added_as_family_member'.tr}',
                                        centerImageUrl: 'assets/images/familymember/ic_family.svg', onPositiveButtonClick: () => {controller.getFamilyMemberOTP()});
                                  });
                                }
                                return Visibility(visible: controller.isLoadingForUser.value, child: const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,)));
                              }),
                              Obx(() {
                                if (controller.isSuccess.value) {
                                  Future.delayed(Duration.zero, () async {
                                    Get.off(FamilyMemebrOtpVerificationCodePage(), binding: FamilyMemberOtpVerificationCodeBinding(), arguments: {
                                      KEY_IS_EXISTING_USER: controller.isExistingUser,
                                      KEY_RELATION_DTO: controller.relationDTO.value,
                                      KEY_FAMILY_MEMBER_OTP_RESPONSE: controller.familyMemberOTPResponse,
                                      KEY_USER_DTO: controller.userDTO,
                                      KEY_PHONE_NUMBER: controller.phoneNumController.text,
                                    });
                                  });
                                }
                                return Visibility(visible: controller.isLoading.value, child: const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,)));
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
      );
  }
}
const String KEY_IS_EXISTING_USER = 'isExistingUser';
const String KEY_FAMILY_MEMBER_OTP_RESPONSE = 'family_member_otp_response';
const String KEY_RELATION_DTO = 'relation_dto';
const String KEY_USER_DTO = 'user_dto';
const String KEY_SIGNUP_DTO = 'signup_dto';
const String KEY_PHONE_NUMBER = 'phone_number';
const String KEY_HOUSEHOLD_ID = 'household_id';
