import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/addfamilymemberotpverificationcode/bindings/family_member_otp_verification_code_binding.dart';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/addfamilymemberotpverificationcode/presentation/view/family_member_otp_verification_code_page.dart';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/presentation/controller/add_family_member_controller.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/color_util.dart';
import '../../../../../widget/cmed_dropdown_item_view.dart';
import '../../../../../widget/cmed_dropdown_view.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_radio_button.dart';
import '../../../../../widget/cmed_text_field_for_number.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/dialog/cmed_dialog.dart';
import '../../../../../widget/dialog/cmed_dropdown_dialog.dart';
import '../../../../auth/forgot-password/bindings/verification_code_binding.dart';
import '../../../../auth/forgot-password/presentation/view/verification_code_page.dart';
import '../../../../masterdata/utils/master_data_constant.dart';


class AddFamilyMemberPage extends GetView<AddFamilyMemberController> {
  static String PATH = '/add_family_member_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                                padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                                child: Text('label_relationship'.tr,
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),),
                              ),
                              const SizedBox(
                                height: 4.0,
                              ),

                              Obx(() => Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                                child: CMEDDropdownItemView(controller.relationDTO.value.labelEn ?? 'label_select'.tr, () {
                                  CMEDDropdownDialog.showDropdownListDialog('label_blood_group'.tr, controller.getRelationWithoutSelf()!, controller.relationDTO.value, onItemSelected: (MasterDataDTO data) {
                                    controller.relationDTO.value = data;
                                  });
                                }),
                              )),
                              // CMEDDropdownWidget ( [MasterDataDTO(labelEn:'Sister',value: 1),MasterDataDTO(labelEn:'Brother',value: 1),
                              //   MasterDataDTO(labelEn:'Daughter',value: 1),MasterDataDTO(labelEn:'Father',value: 1),MasterDataDTO(labelEn:'Mother',value: 1),MasterDataDTO(labelEn:'Son',value: 1),
                              // ],dropdownTitle: "Sister",onItemSelected: (item){
                              //   MasterDataDTO data = item;
                              //   debugPrint("item: ${data.labelEn} value: ${data.value}");
                              // },),

                              const SizedBox(
                                height: 24.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                                child: Text('label_has_cmed_account'.tr,
                                  style:const TextStyle(
                                    fontSize: 14.0,
                                    color: CMEDColor.blackColor,
                                    fontWeight: FontWeight.bold,
                                  ),),
                              ),
                              const SizedBox(
                                height: 4.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                                child: Container(
                                  color: CMEDColor.accentBackgroundColor,
                                  height: 48,
                                  child: CMEDRadioButton((data) {
                                    MasterDataDTO radioItem = data;
                                    debugPrint("data:$data");
                                    controller.hasCMEDAccount.value = radioItem.value ?? 0;
                                    controller.isSelectOption.value = true;
                                  },
                                    [
                                      MasterDataDTO(labelEn: "Yes", value: 0),
                                      MasterDataDTO(labelEn: "No", value: 1)
                                    ],
                                    isHorizontal: true,),
                                ),
                              ),
                              const SizedBox(
                                height: 24.0,
                              ),
                              Obx(() =>  Visibility(
                                visible: controller.isSelectOption.value,
                                child: Padding(
                                  padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                                  child:  CMEDTextFieldForNumber('label_phone_num'.tr,
                                    textEditingController: controller.phoneNumController,
                                    onValidator: (value) {
                                      return controller.validatePhoneNumber(value!);
                                    },
                                  ),
                                ),
                              )),
                              const SizedBox(
                                height: 6.0,
                              ),


                            ],
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                      child: Stack(
                        children: [
                        Stack(
                          children:[ Row(
                            children: [
                              Expanded(
                                child: CMEDWhiteElevatedButton(
                                  'label_next'.tr,
                                      () => {
                                        if(controller.hasCMEDAccount.value == 1){
                                          CMEDDialogs.showDoubleButtonDialog(
                                              'register ${controller
                                                  .phoneNumController
                                                  .text} as a new user',
                                              centerImageUrl: 'assets/images/family_member.svg',
                                              onPositiveButtonClick: () =>
                                              {
                                                controller.getFamilyMemberOTP()
                                              })
                                        }else if (controller.hasCMEDAccount.value == 0){
                                          controller.getUser(),

                                        }
                                  },
                                ),
                              ),

                            ],
                          ),
                            Obx(() {
                              if (controller.isUserFound.value && controller.hasCMEDAccount.value == 0) {
                                Future.delayed(Duration.zero, () async {
                                  CMEDDialogs.showDoubleButtonDialog(
                                      '${controller
                                          .userName
                                          .toString()} will be added as a family member.',
                                      centerImageUrl: 'assets/images/family_member.svg',
                                      onPositiveButtonClick: () =>
                                      {
                                        controller.getFamilyMemberOTP()
                                      });
                                });
                              }
                              return Visibility(
                                  visible: controller.isLoadingForUser.value,
                                  child: const Center(
                                      child: CircularProgressIndicator()));
                            }),
                ],
                        ),
                          Obx(() {
                            if (controller.isSuccess.value) {
                              Future.delayed(Duration.zero, () async {
                                Get.off(FamilyMemebrOtpVerificationCodePage(),
                                    binding: FamilyMemberOtpVerificationCodeBinding(),arguments: {
                                  "isExistingUser":controller.isExistingUser,
                                      "familyMemberOtpResponse": controller.familyMemberOTPResponse,
                                      "userDto": controller.userDTO,
                                      "phoneNumber":controller.phoneNumController,
                                    });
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
                  ],
                ),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}