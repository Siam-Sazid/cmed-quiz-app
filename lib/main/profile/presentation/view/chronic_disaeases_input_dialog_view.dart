import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../enum/disability_enum.dart';
import '../../../../enum/yes_no_enum.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/date_utils.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_birth_date_picker.dart';
import '../../../../widget/cmed_checkbox.dart';
import '../../../../widget/cmed_radio_button.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../sidemenu/menu_dashboard_page.dart';
import '../controller/medical_profile_controller.dart';

class ChronicDiseasesInputDialogView extends GetView<MedicalProfileController> {

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CMEDColor.whiteColor,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Container(
        child: ListBody(
          children: [
            Form(
              key: controller.formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: ListBody(
                children: [
                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    '${'label_diabetic'.tr}*',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasChronicDiabatic.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                      selectedItemPosition: controller.hasChronicDiabatic.value == true ? 0 : controller.hasChronicDiabatic.value == false ? 1 : null,
                  ),
                  Obx(() => Visibility(
                    visible: controller.hasChronicDiabatic.value == true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'label_duration'.tr}*',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: CMEDBirthDatePicker(
                            hint: controller.chronicDiabaticDurationDateController.text.isEmpty ? 'label_start_date'.tr : controller.chronicDiabaticDurationDateController.text,
                            onDateSelect: (DateTime date) {
                              controller.chronicDiabaticDurationDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                            },
                          ),
                        ),
                      ],
                    ),
                  )),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    '${'label_hypertensive'.tr}*',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasChronicHypertensive.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                      selectedItemPosition: controller.hasChronicHypertensive.value == true ? 0 : controller.hasChronicHypertensive.value == false ? 1 : null,
                  ),
                  Obx(() => Visibility(
                    visible: controller.hasChronicHypertensive.value == true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'label_duration'.tr}*',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: CMEDBirthDatePicker(
                            hint:  controller.chronicHypertensiveDurationDateController.text.isEmpty ? 'label_start_date'.tr : controller.chronicHypertensiveDurationDateController.text,
                            onDateSelect: (DateTime date) {
                              controller.chronicHypertensiveDurationDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                            },
                          ),
                        ),
                      ],
                    ),
                  )),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_asthma'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasChronicAsthma.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                      selectedItemPosition: controller.hasChronicAsthma.value == true ? 0 : controller.hasChronicAsthma.value == false ? 1 : null,
                  ),
                  Obx(() => Visibility(
                    visible: controller.hasChronicAsthma.value == true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'label_duration'.tr}*',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: CMEDBirthDatePicker(
                            hint:  controller.chronicAsthmaDurationDateController.text.isEmpty ? 'label_start_date'.tr : controller.chronicAsthmaDurationDateController.text,
                            onDateSelect: (DateTime date) {
                              controller.chronicAsthmaDurationDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                            },
                          ),
                        ),
                      ],
                    ),
                  )),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_copd'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasChronicCOPD.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                    selectedItemPosition: controller.hasChronicCOPD.value == true ? 0 : controller.hasChronicCOPD.value == false ? 1 : null,
                  ),
                  Obx(() => Visibility(
                    visible: controller.hasChronicCOPD.value == true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'label_duration'.tr}*',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: CMEDBirthDatePicker(
                            hint:  controller.chronicCOPDDurationDateController.text.isEmpty ? 'label_start_date'.tr : controller.chronicCOPDDurationDateController.text,
                            onDateSelect: (DateTime date) {
                              controller.chronicCOPDDurationDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                            },
                          ),
                        ),
                      ],
                    ),
                  )),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_kidney_disease'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasChronicKidneyDisease.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                    selectedItemPosition: controller.hasChronicKidneyDisease.value == true ? 0 : controller.hasChronicKidneyDisease.value == false ? 1 : null,
                  ),
                  Obx(() => Visibility(
                    visible: controller.hasChronicKidneyDisease.value == true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'label_duration'.tr}*',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: CMEDBirthDatePicker(
                            hint:  controller.chronicKidneyDiseaseDurationDateController.text.isEmpty ? 'label_start_date'.tr : controller.chronicKidneyDiseaseDurationDateController.text,
                            onDateSelect: (DateTime date) {
                              controller.chronicKidneyDiseaseDurationDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                            },
                          ),
                        ),
                      ],
                    ),
                  )),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_heart_disease'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasChronicHeartDisease.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                      selectedItemPosition: controller.hasChronicHeartDisease.value == true ? 0 : controller.hasChronicHeartDisease.value == false ? 1 : null,
                  ),
                  Obx(() => Visibility(
                    visible: controller.hasChronicHeartDisease.value == true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'label_duration'.tr}*',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: CMEDBirthDatePicker(
                            hint:  controller.chronicHeartDiseaseDurationDateController.text.isEmpty ? 'label_start_date'.tr : controller.chronicHeartDiseaseDurationDateController.text,
                            onDateSelect: (DateTime date) {
                              controller.chronicHeartDiseaseDurationDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                            },
                          ),
                        ),
                      ],
                    ),
                  )),



                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_stroke'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasChronicStroke.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                      selectedItemPosition: controller.hasChronicStroke.value == true ? 0 : controller.hasChronicStroke.value == false ? 1 : null,
                  ),
                  Obx(() => Visibility(
                    visible: controller.hasChronicStroke.value == true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'label_duration'.tr}*',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: CMEDBirthDatePicker(
                            hint:  controller.chronicStrokeDurationDateController.text.isEmpty ? 'label_start_date'.tr : controller.chronicStrokeDurationDateController.text,
                            onDateSelect: (DateTime date) {
                              controller.chronicStrokeDurationDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                            },
                          ),
                        ),
                      ],
                    ),
                  )),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_cancer'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasChronicCancer.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                      selectedItemPosition: controller.hasChronicCancer.value == true ? 0 : controller.hasChronicCancer.value == false ? 1 : null,
                  ),
                  Obx(() => Visibility(
                    visible: controller.hasChronicCancer.value == true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${'label_duration'.tr}*',
                          style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: CMEDBirthDatePicker(
                            hint:  controller.chronicCancerDurationDateController.text.isEmpty ? 'label_start_date'.tr : controller.chronicCancerDurationDateController.text,
                            onDateSelect: (DateTime date) {
                              controller.chronicCancerDurationDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                            },
                          ),
                        ),
                      ],
                    ),
                  )),


                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_disability'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasChronicDisability.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                      selectedItemPosition: controller.hasChronicDisability.value == true ? 0 : controller.hasChronicDisability.value == false ? 1 : null,
                  ),
                  Obx(() => Visibility(
                    visible: controller.hasChronicDisability.value == true,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: CMEDCheckbox(
                                controller.allDisabilities.contains(DisabilityEnum.VISION.labelEn),
                                label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected)??true) ? DisabilityEnum.VISION.labelEn : DisabilityEnum.VISION.labelBn,
                                textColor: CMEDColor.primaryColor,
                                textSize: 14,
                                onChecked: (checked) {
                                  if(checked) {
                                    controller.allDisabilities.add(DisabilityEnum.VISION.labelEn);
                                    print(controller.allDisabilities.toString());
                                  } else {
                                    controller.allDisabilities.removeWhere((item) => item == DisabilityEnum.VISION.labelEn);
                                    print(controller.allDisabilities.toString());
                                  }
                                },
                              ),
                            ),
                            Flexible(
                              child: CMEDCheckbox(
                                controller.allDisabilities.contains(DisabilityEnum.HEARING.labelEn),
                                label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected)??true) ? DisabilityEnum.HEARING.labelEn : DisabilityEnum.HEARING.labelBn,
                                textColor: CMEDColor.primaryColor,
                                textSize: 14,
                                onChecked: (checked) {
                                  if(checked) {
                                    controller.allDisabilities.add(DisabilityEnum.HEARING.labelEn);
                                  } else {
                                    controller.allDisabilities.removeWhere((item) => item == DisabilityEnum.HEARING.labelEn);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Flexible(
                              child: CMEDCheckbox(
                                controller.allDisabilities.contains(DisabilityEnum.SPEECH.labelEn),
                                label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected)??true) ? DisabilityEnum.SPEECH.labelEn : DisabilityEnum.SPEECH.labelBn,
                                textColor: CMEDColor.primaryColor,
                                textSize: 14,
                                onChecked: (checked) {
                                  if(checked) {
                                    controller.allDisabilities.add(DisabilityEnum.SPEECH.labelEn);
                                  } else {
                                    controller.allDisabilities.removeWhere((item) => item == DisabilityEnum.SPEECH.labelEn);
                                  }
                                },
                              ),
                            ),
                            Flexible(
                              child: CMEDCheckbox(
                                controller.allDisabilities.contains(DisabilityEnum.PHYSICAL_DISABILITY.labelEn),
                                label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected)??true) ? DisabilityEnum.PHYSICAL_DISABILITY.labelEn.replaceAll(" ", "\n") : DisabilityEnum.PHYSICAL_DISABILITY.labelBn.replaceAll(" ", "\n"),
                                textColor: CMEDColor.primaryColor,
                                textSize: 14,
                                onChecked: (checked) {
                                  if(checked) {
                                    controller.allDisabilities.add(DisabilityEnum.PHYSICAL_DISABILITY.labelEn);
                                  } else {
                                    controller.allDisabilities.removeWhere((item) => item == DisabilityEnum.PHYSICAL_DISABILITY.labelEn);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Flexible(
                              child: CMEDCheckbox(
                                controller.allDisabilities.contains(DisabilityEnum.MENTAL.labelEn),
                                label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected)??true) ? DisabilityEnum.MENTAL.labelEn : DisabilityEnum.MENTAL.labelBn,
                                textColor: CMEDColor.primaryColor,
                                textSize: 14,
                                onChecked: (checked) {
                                  if(checked) {
                                    controller.allDisabilities.add(DisabilityEnum.MENTAL.labelEn);
                                  } else {
                                    controller.allDisabilities.removeWhere((item) => item == DisabilityEnum.MENTAL.labelEn);
                                  }
                                },
                              ),
                            ),
                            Flexible(
                              child: CMEDCheckbox(
                                controller.allDisabilities.contains(DisabilityEnum.AUTISM.labelEn),
                                label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected)??true) ? DisabilityEnum.AUTISM.labelEn : DisabilityEnum.AUTISM.labelBn,
                                textColor: CMEDColor.primaryColor,
                                textSize: 14,
                                onChecked: (checked) {
                                  if(checked) {
                                    controller.allDisabilities.add(DisabilityEnum.AUTISM.labelEn);
                                  } else {
                                    controller.allDisabilities.removeWhere((item) => item == DisabilityEnum.AUTISM.labelEn);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Flexible(
                              child: CMEDCheckbox(
                                controller.allDisabilities.contains(DisabilityEnum.PARALYSIS.labelEn),
                                label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected)??true) ? DisabilityEnum.PARALYSIS.labelEn : DisabilityEnum.PARALYSIS.labelBn,
                                textColor: CMEDColor.primaryColor,
                                textSize: 14,
                                onChecked: (checked) {
                                  if(checked) {
                                    controller.allDisabilities.add(DisabilityEnum.PARALYSIS.labelEn);
                                  } else {
                                    controller.allDisabilities.removeWhere((item) => item == DisabilityEnum.PARALYSIS.labelEn);
                                  }
                                },
                              ),
                            ),
                            Flexible(
                              child: CMEDCheckbox(
                                controller.allDisabilities.contains(DisabilityEnum.OTHER.labelEn),
                                label: (GetStorage().read(PrefKey.keyIsEnglishLanguageSelected)??true) ? DisabilityEnum.OTHER.labelEn : DisabilityEnum.OTHER.labelBn,
                                textColor: CMEDColor.primaryColor,
                                textSize: 14,
                                onChecked: (checked) {
                                  if(checked) {
                                    controller.allDisabilities.add(DisabilityEnum.OTHER.labelEn);
                                  } else {
                                    controller.allDisabilities.removeWhere((item) => item == DisabilityEnum.OTHER.labelEn);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        Obx(() => Visibility(
                          visible: controller.hasChronicDisability.value == true,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${'label_duration'.tr}*',
                                style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                child: CMEDBirthDatePicker(
                                  hint:  controller.chronicDisabilityDurationDateController.text.isEmpty ? 'label_start_date'.tr : controller.chronicDisabilityDurationDateController.text,
                                  onDateSelect: (DateTime date) {
                                    controller.chronicDisabilityDurationDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                                  },
                                ),
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  )),
                ],
              ),
            ),


            const SizedBox(
              height: 16.0,
            ),
            Obx(() => Visibility(visible: controller.isLoading.value,
                child: const Center(child: CircularProgressIndicator())
            )),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                    child: CMEDWhiteElevatedButton(
                      'label_save'.tr, () => {
                        controller.updateChronicDiseasesProfile()
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12,),
                Expanded(
                  child: CMEDWhiteElevatedButton('label_cancel'.tr, () => {
                    Get.back()
                  },
                    buttonTextColor: CMEDColor.colorRed,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 16.0,
            ),
          ],
        ),
      ),
    );
  }
}
