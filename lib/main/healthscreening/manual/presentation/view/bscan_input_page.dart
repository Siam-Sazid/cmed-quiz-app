import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../enum/yes_no_enum.dart';
import '../../../../../prefkey/pref_key.dart';
import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_button_yes_no.dart';
import '../../../../../widget/cmed_checkbox.dart';
import '../../../../../widget/cmed_dropdown_view.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_primary_elevated_button.dart';
import '../../../../../widget/cmed_radio_button.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../healthrecord/presentation/view/screening_report_result_details.dart';
import '../../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/bscan_input_controller.dart';

class BScanInputPage extends GetView<BScanInputController> {
  static String PATH = '/bscan_input_page';

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if(controller.canBack()) {
          return true;
        }

        controller.previousPageSection();
        return false;
      },
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).requestFocus(FocusNode());
        },
        child: Scaffold(
          body: SafeArea(
            child: Form(
              key: controller.screeningReportFormKey,
              child: Column(
                children: [
                  CMEDHeaderWithBack(
                    'label_breast_cancer'.tr,
                    onClickAction: () => {
                      if(controller.canBack()) {
                        Get.back(),
                      } else {
                        controller.previousPageSection()
                      }
                    },
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Card(
                              shadowColor: CMEDColor.primaryColor,
                              elevation: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: <Widget>[
                                    //section 1
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 1,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const SizedBox(
                                              height: 8,
                                            ),
                                            Text(
                                              'label_age'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 4,
                                            ),
                                            CMEDTextField('label_age'.tr, keyboardType: const TextInputType.numberWithOptions(decimal: false, signed: false), inputFormatters: [FilteringTextInputFormatter.digitsOnly], textEditingController: controller.ageEditTextController, autovalidateMode: AutovalidateMode.onUserInteraction, onSaved: (value) {}, onValidator: (value) {
                                              if (!GetUtils.isNum(value) || GetUtils.isLowerThan(double.parse(value), 1) || GetUtils.isGreaterThan(double.parse(value), 150)) {
                                                return "${'error_message_invalid_range'.tr} (1-150)";
                                              }
                                              return null;
                                            }),
                                            const SizedBox(
                                              height: 8,
                                            ),

                                            Text(
                                              'label_bmi'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child: CMEDTextField('label_height_feet'.tr, keyboardType: const TextInputType.numberWithOptions(decimal: false, signed: false), inputFormatters: [FilteringTextInputFormatter.digitsOnly], textEditingController: controller.heightInFeetEditTextController, autovalidateMode: AutovalidateMode.onUserInteraction, onSaved: (value) {}, onValidator: (value) {
                                                    if (!GetUtils.isNum(value) || GetUtils.isLowerThan(double.parse(value), 0) || GetUtils.isGreaterThan(double.parse(value), 7)) {
                                                      return "${'error_message_invalid_range'.tr} (0-7)";
                                                    }
                                                    return null;
                                                  }),
                                                ),
                                                const SizedBox(
                                                  width: 8,
                                                ),
                                                Expanded(
                                                  child: CMEDTextField('label_height_inch'.tr, keyboardType: const TextInputType.numberWithOptions(decimal: false, signed: false), inputFormatters: [FilteringTextInputFormatter.digitsOnly], textEditingController: controller.heightInInchEditTextController, autovalidateMode: AutovalidateMode.onUserInteraction, onSaved: (value) {}, onValidator: (value) {
                                                    if (!GetUtils.isNum(value) || GetUtils.isLowerThan(double.parse(value), 0) || GetUtils.isGreaterThan(double.parse(value), 11.99)) {
                                                      return "${'error_message_invalid_range'.tr} (0-11.99)";
                                                    }
                                                    return null;
                                                  }),
                                                ),
                                              ],
                                            ),
                                            CMEDTextField('label_weight'.tr, keyboardType: const TextInputType.numberWithOptions(decimal: false, signed: false), inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))], textEditingController: controller.weightEditTextController, autovalidateMode: AutovalidateMode.onUserInteraction, onSaved: (value) {}, onValidator: (value) {
                                              if (!GetUtils.isNum(value) || GetUtils.isLowerThan(double.parse(value), 0.5) || GetUtils.isGreaterThan(double.parse(value), 500)) {
                                                return "${'error_message_invalid_range'.tr} (0.5-500)";
                                              }
                                              return null;
                                            }),
                                            const SizedBox(
                                              height: 16,
                                            ),



                                            Text(
                                              'label_bscan_menstrual_period_age'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            CMEDDropdownWidget(
                                              controller.menstrualCycleYearList,
                                              dropdownTitle: controller.selecteedMenstrualCycleYear.labelEn ?? "label_year".tr,
                                              onItemSelected: (data) {
                                                controller.selecteedMenstrualCycleYear = data;
                                                controller.isSubmitPressed.value = false;
                                              },
                                              padding: const EdgeInsets.symmetric(vertical: 8),
                                            ),
                                            Visibility(
                                              visible: controller.isSubmitPressed.value && controller.selecteedMenstrualCycleYear.value == null ? true: false,
                                              child: Padding(
                                                padding: const EdgeInsets.only(left:16.0),
                                                child: Text(
                                                  'error_message_please_select'.tr,
                                                  style: const TextStyle(color: Colors.red, fontSize: 12),
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),

                                            Text(
                                              'label_bscan_prf_married'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            CMEDRadioButton(
                                                (data) {
                                                  controller.isMarried.value = data.value == YesNoEnum.YES.value ? true : false;
                                                  controller.prfMarried = controller.isMarried.value;
                                                },
                                                controller.yesNoList,
                                                isHorizontal: true,
                                                selectedItemPosition: controller.isMarried.value ? 0: 1,
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),

                                            Visibility(
                                                visible: controller.isMarried.value,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'label_bscan_prf_have_children'.tr,
                                                      style: CMEDTextUtils.inputTextLabelStyle,
                                                    ),
                                                    CMEDRadioButton(
                                                      (data) {
                                                        controller.hasChildren.value = data.value == YesNoEnum.YES.value ? true : false;
                                                        controller.prfHaveChildren = controller.hasChildren.value;
                                                      },
                                                      controller.yesNoList,
                                                      isHorizontal: true,
                                                      selectedItemPosition: controller.hasChildren.value ? 0: 1,
                                                    ),
                                                    const SizedBox(
                                                      height: 8,
                                                    ),

                                                  ],
                                                ),
                                              ),



                                            Visibility(
                                                visible: controller.isMarried.value && controller.hasChildren.value,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'label_bscan_prf_first_child_birth_age'.tr,
                                                      style: CMEDTextUtils.inputTextLabelStyle,
                                                    ),
                                                    CMEDDropdownWidget(
                                                      controller.firstChildBornYearList,
                                                      dropdownTitle: controller.selecteedFirstChildBornYear.labelEn ?? "label_year".tr,
                                                      onItemSelected: (data) {
                                                        controller.selecteedFirstChildBornYear = data;
                                                        controller.isSubmitPressed.value = false;
                                                      },
                                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                                    ),
                                                    Visibility(
                                                      visible: controller.isSubmitPressed.value && controller.selecteedFirstChildBornYear.value == null ? true: false,
                                                      child: Padding(
                                                        padding: const EdgeInsets.only(left:16.0),
                                                        child: Text(
                                                          'error_message_please_select'.tr,
                                                          style: const TextStyle(color: Colors.red, fontSize: 12),
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(
                                                      height: 8,
                                                    ),

                                                    Text(
                                                      'label_bscan_prf_child_breastfeed'.tr,
                                                      style: CMEDTextUtils.inputTextLabelStyle,
                                                    ),
                                                    CMEDRadioButton(
                                                      (data) {
                                                        controller.prfChildBreastFeed = data.value == YesNoEnum.YES.value ? true : false;
                                                      },
                                                      controller.yesNoList,
                                                      isHorizontal: true,
                                                      selectedItemPosition: controller.prfChildBreastFeed ? 0: 1,
                                                    ),
                                                    const SizedBox(
                                                      height: 8,
                                                    ),
                                                  ],
                                                ),
                                              ),


                                            Text(
                                              'label_bscan_prf_breast_disease'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            CMEDRadioButton(
                                              (data) {
                                                controller.prfBreastDisease = data.value == YesNoEnum.YES.value ? true : false;
                                              },
                                              controller.yesNoList,
                                              isHorizontal: true,
                                              selectedItemPosition: controller.prfBreastDisease ? 0: 1,
                                            ),
                                            const SizedBox(
                                              height: 8,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),


                                    //section 2
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 2,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'label_bscan_bc_in_familly'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            CMEDRadioButton(
                                              (data) {
                                                controller.hasBCInFamilyMember.value = data.value == YesNoEnum.YES.value ? true : false;
                                                controller.bcInFamilly = controller.hasBCInFamilyMember.value;
                                              },
                                              controller.yesNoList,
                                              isHorizontal: true,
                                              selectedItemPosition: controller.hasBCInFamilyMember.value ? 0 : 1,
                                            ),
                                            Visibility(
                                                visible: controller.hasBCInFamilyMember.value,
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Flexible(
                                                          child: CMEDCheckbox(
                                                            controller.frfMother,
                                                            isMarqueeTitle: true,
                                                            label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected) ?? true) ? controller.familyMemberRelationList[0].labelEn : controller.familyMemberRelationList[0].labelBn,
                                                            textColor: CMEDColor.primaryColor,
                                                            textSize: 14,
                                                            onChecked: (checked) {
                                                              controller.frfMother = checked;
                                                            },
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: CMEDCheckbox(
                                                            controller.frfSister,
                                                            isMarqueeTitle: true,
                                                            label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected) ?? true) ? controller.familyMemberRelationList[1].labelEn : controller.familyMemberRelationList[1].labelBn,
                                                            textColor: CMEDColor.primaryColor,
                                                            textSize: 14,
                                                            onChecked: (checked) {
                                                              controller.frfSister = checked;
                                                            },
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        Flexible(
                                                          child: CMEDCheckbox(
                                                            controller.frfDaughter,
                                                            isMarqueeTitle: true,
                                                            label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected) ?? true) ? controller.familyMemberRelationList[2].labelEn : controller.familyMemberRelationList[2].labelBn,
                                                            textColor: CMEDColor.primaryColor,
                                                            textSize: 14,
                                                            onChecked: (checked) {
                                                              controller.frfDaughter = checked;
                                                            },
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: CMEDCheckbox(
                                                            controller.frfMaternalAunt,
                                                            isMarqueeTitle: true,
                                                            label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected) ?? true) ? controller.familyMemberRelationList[3].labelEn : controller.familyMemberRelationList[3].labelBn,
                                                            textColor: CMEDColor.primaryColor,
                                                            textSize: 14,
                                                            onChecked: (checked) {
                                                              controller.frfMaternalAunt = checked;
                                                            },
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        Flexible(
                                                          child: CMEDCheckbox(
                                                            controller.frfMaternalGrandmother,
                                                            isMarqueeTitle: true,
                                                            label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected) ?? true) ? controller.familyMemberRelationList[4].labelEn : controller.familyMemberRelationList[4].labelBn,
                                                            textColor: CMEDColor.primaryColor,
                                                            textSize: 14,
                                                            onChecked: (checked) {
                                                              controller.frfMaternalGrandmother = checked;
                                                            },
                                                          ),
                                                        ),
                                                        Flexible(
                                                          child: CMEDCheckbox(
                                                            controller.frfPaternalAunt,
                                                            isMarqueeTitle: true,
                                                            label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected) ?? true) ? controller.familyMemberRelationList[5].labelEn : controller.familyMemberRelationList[5].labelBn,
                                                            textColor: CMEDColor.primaryColor,
                                                            textSize: 14,
                                                            onChecked: (checked) {
                                                              controller.frfPaternalAunt = checked;
                                                            },
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        Flexible(
                                                          child: CMEDCheckbox(
                                                            controller.frfPaternalGrandmother,
                                                            isMarqueeTitle: true,
                                                            label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected) ?? true) ? controller.familyMemberRelationList[6].labelEn : controller.familyMemberRelationList[6].labelBn,
                                                            textColor: CMEDColor.primaryColor,
                                                            textSize: 14,
                                                            onChecked: (checked) {
                                                              controller.frfPaternalGrandmother = checked;
                                                            },
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),



                                    //section 3
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 3,
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "assets/images/measurement/bscan_measurement_image_1.png",
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              'label_bscan_bsa_discomfort_or_armpit'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            CMEDButtonYesNo(
                                                (data) {
                                                  controller.bsaDiscomfortorArmpit = data;
                                                  Future.delayed(const Duration(milliseconds: 150), () async {
                                                    controller.nextPageSection();
                                                  });
                                                },
                                                selectedValue: controller.bsaDiscomfortorArmpit,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),




                                    //section 4
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 4,
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "assets/images/measurement/bscan_measurement_image_2.png",
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              'label_bscan_bsa_abnormal_size_or_change_shape'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            CMEDButtonYesNo(
                                                (data) {
                                                  controller.bsaAbnormalSizeOrChangeShape = data;
                                                  Future.delayed(const Duration(milliseconds: 150), () async {
                                                    controller.nextPageSection();
                                                  });
                                                },
                                                selectedValue: controller.bsaAbnormalSizeOrChangeShape,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),



                                    //section 5
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 5,
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "assets/images/measurement/bscan_measurement_image_3.png",
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              'label_bscan_bsa_dimpled_or_nipple_like_an_orange'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            CMEDButtonYesNo(
                                                (data) {
                                                  controller.bsaDimpledOrNippleLikeAnOrange = data;
                                                  Future.delayed(const Duration(milliseconds: 150), () async {
                                                    controller.nextPageSection();
                                                  });
                                                },
                                                selectedValue: controller.bsaDimpledOrNippleLikeAnOrange,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),



                                    //section 6
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 6,
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "assets/images/measurement/bscan_measurement_image_4.png",
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              'label_bscan_bsa_wound_or_ulcer_nipple_for_two_month'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            CMEDButtonYesNo(
                                                (data) {
                                                  controller.bsaWoundOrUlcerNippleForTwoMonth = data;
                                                  Future.delayed(const Duration(milliseconds: 150), () async {
                                                    controller.nextPageSection();
                                                  });
                                                },
                                                selectedValue: controller.bsaWoundOrUlcerNippleForTwoMonth,
                                            ),

                                          ],
                                        ),
                                      ),
                                    ),


                                    //section 7
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 7,
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "assets/images/measurement/bscan_measurement_image_5.png",
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              'label_bscan_bsa_nipple_turned_inwards_not_outwards'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            CMEDButtonYesNo(
                                                (data) {
                                                  controller.bsaNippleTurnedInwardsNotOutwards = data;
                                                  Future.delayed(const Duration(milliseconds: 150), () async {
                                                    controller.nextPageSection();
                                                  });
                                                },
                                                selectedValue: controller.bsaNippleTurnedInwardsNotOutwards,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),



                                    //section 8
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 8,
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "assets/images/measurement/bscan_measurement_image_6.png",
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              'label_bscan_bsa_discharge_from_nipple_as_blood_or_pus'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            CMEDButtonYesNo(
                                                (data) {
                                                  controller.bsaDischargeFromNippleAsBloodOrPus = data;
                                                  Future.delayed(const Duration(milliseconds: 150), () async {
                                                    controller.nextPageSection();
                                                  });
                                                },
                                                selectedValue: controller.bsaDischargeFromNippleAsBloodOrPus,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),



                                    //section 9
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 9,
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "assets/images/measurement/bscan_measurement_image_7.png",
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              'label_bscan_bsa_redness_at_last_two_weeks'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            CMEDButtonYesNo(
                                                (data) {
                                                  controller.bsaRednessTtLastTwoWeeks = data;
                                                  Future.delayed(const Duration(milliseconds: 150), () async {
                                                    controller.nextPageSection();
                                                  });
                                                },
                                                selectedValue: controller.bsaRednessTtLastTwoWeeks,
                                            ),

                                          ],
                                        ),
                                      ),
                                    ),


                                    //section 10
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 10,
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "assets/images/measurement/bscan_measurement_image_8.png",
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              'label_bscan_bsa_lump_or_swelling'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            CMEDButtonYesNo(
                                                (data) {
                                                  controller.bsaLumpOrSwelling = data;
                                                  Future.delayed(const Duration(milliseconds: 150), () async {
                                                    controller.nextPageSection();
                                                  });
                                                },
                                                selectedValue: controller.bsaLumpOrSwelling,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),



                                    //section 11
                                    Obx(
                                      ()=> Visibility(
                                        visible: controller.pageSection.value == 11,
                                        child: Column(
                                          children: [
                                            Image.asset(
                                              "assets/images/measurement/bscan_measurement_image_9.png",
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            Text(
                                              'label_bscan_bsa_lump_or_swelling_in_armpit'.tr,
                                              style: CMEDTextUtils.inputTextLabelStyle,
                                            ),
                                            const SizedBox(
                                              height: 16,
                                            ),
                                            CMEDButtonYesNo(
                                                (data) {
                                                  controller.bsaLumpOrSwellingInArmpit = data;
                                                  controller.swellingInArmpit.value = data;
                                                },
                                                selectedValue: controller.bsaLumpOrSwellingInArmpit,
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
                          Stack(
                            children: [
                              Obx(
                                ()=> Visibility(
                                  visible: controller.pageSection.value == 1 || controller.pageSection.value == 2 || (controller.pageSection.value == controller.lastPageSection.value && controller.swellingInArmpit.value != null),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: CMEDWhiteElevatedButton(
                                        'label_next'.tr,
                                            () => {
                                          if(controller.pageSection.value == controller.lastPageSection.value) {
                                            controller.sendMeasurement()
                                          } else {
                                            controller.nextPageSection()
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Obx(() {
                                if (controller.isSuccess.value) {
                                  controller.isSuccess.value = false;
                                  Future.delayed(Duration.zero, () async {
                                    Get.offNamed(ScreeningReportResultDetails.PATH, arguments: [
                                      {"screeningReport": controller.screeningReport.value}
                                    ]);
                                  });
                                }
                                return Visibility(
                                    visible: controller.isLoading.value,
                                    child: const Center(
                                        child: CircularProgressIndicator(
                                      color: CMEDColor.colorGreen,
                                    )));
                              }),
                            ],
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
      ),
    );
  }
}
