import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../enum/yes_no_enum.dart';
import '../../../../utils/date_utils.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_birth_date_picker.dart';
import '../../../../widget/cmed_checkbox.dart';
import '../../../../widget/cmed_radio_button.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/medical_profile_controller.dart';

class ChronicDiseasesInputDialogView extends GetView<MedicalProfileController> {

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CMEDColor.whiteColor,
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Form(
                key: controller.formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 8.0,
                    ),
                    Text(
                      '${'label_diabetic'.tr}*',
                      style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CMEDRadioButton(
                            (data) {
                              controller.hasChronicDiabatic = data.value == YesNoEnum.YES.value ?  true : false;
                              controller.showChronicDiabaticDurationInput.value = controller.hasChronicDiabatic!;
                            },
                            [
                              MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                              MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                            ],
                            isHorizontal: true,
                            isSelectDefaultValue: controller.hasChronicDiabatic
                        ),
                      ],
                    ),
                    Obx(() => Visibility(
                      visible: controller.showChronicDiabaticDurationInput.isTrue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${'label_duration'.tr}',
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: CMEDBirthDatePicker(
                              title: 'label_duration'.tr,
                              hint: CustomDateUtils.format(10102020),
                              onDateSelect: (DateTime date) {
                                controller.chronicDiabaticDurationDateController.text = date.toString();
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CMEDRadioButton(
                                (data) {
                              controller.hasChronicHypertensive = data.value == YesNoEnum.YES.value ?  true : false;
                              controller.showChronicHypertensiveDurationInput.value = controller.hasChronicHypertensive!;
                            },
                            [
                              MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                              MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                            ],
                            isHorizontal: true,
                            isSelectDefaultValue: controller.hasChronicHypertensive
                        ),
                      ],
                    ),
                    Obx(() => Visibility(
                      visible: controller.showChronicHypertensiveDurationInput.isTrue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${'label_duration'.tr}',
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: CMEDBirthDatePicker(
                              hint: CustomDateUtils.format(10102020),
                              onDateSelect: (DateTime date) {
                                controller.chronicHypertensiveDurationDateController.text = date.toString();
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CMEDRadioButton(
                                (data) {
                              controller.hasChronicAsthma = data.value == YesNoEnum.YES.value ?  true : false;
                              controller.showChronicAsthmaDurationInput.value = controller.hasChronicAsthma!;
                            },
                            [
                              MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                              MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                            ],
                            isHorizontal: true,
                            isSelectDefaultValue: controller.hasChronicAsthma
                        ),
                      ],
                    ),
                    Obx(() => Visibility(
                      visible: controller.showChronicAsthmaDurationInput.isTrue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${'label_duration'.tr}',
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: CMEDBirthDatePicker(
                              hint: CustomDateUtils.format(10102020),
                              onDateSelect: (DateTime date) {
                                controller.chronicAsthmaDurationDateController.text = date.toString();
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CMEDRadioButton(
                                (data) {
                              controller.hasChronicCOPD = data.value == YesNoEnum.YES.value ?  true : false;
                              controller.showChronicCOPDDurationInput.value = controller.hasChronicCOPD!;
                            },
                            [
                              MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                              MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                            ],
                            isHorizontal: true,
                            isSelectDefaultValue: controller.hasChronicCOPD
                        ),
                      ],
                    ),
                    Obx(() => Visibility(
                      visible: controller.showChronicCOPDDurationInput.isTrue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${'label_duration'.tr}',
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: CMEDBirthDatePicker(
                              hint: CustomDateUtils.format(10102020),
                              onDateSelect: (DateTime date) {
                                controller.chronicCOPDDurationDateController.text = date.toString();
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CMEDRadioButton(
                            (data) {
                              controller.hasChronicKidneyDisease = data.value == YesNoEnum.YES.value ?  true : false;
                              controller.showChronicKidneyDiseaseDurationInput.value = controller.hasChronicKidneyDisease!;
                            },
                            [
                              MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                              MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                            ],
                            isHorizontal: true,
                            isSelectDefaultValue: controller.hasChronicKidneyDisease
                        ),
                      ],
                    ),
                    Obx(() => Visibility(
                      visible: controller.showChronicKidneyDiseaseDurationInput.isTrue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'label_duration'.tr,
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: CMEDBirthDatePicker(
                              hint: CustomDateUtils.format(10102020),
                              onDateSelect: (DateTime date) {
                                controller.chronicKidneyDiseaseDurationDateController.text = date.toString();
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CMEDRadioButton(
                                (data) {
                              controller.hasChronicHeartDisease = data.value == YesNoEnum.YES.value ?  true : false;
                              controller.showChronicHeartDiseaseDurationInput.value = controller.hasChronicHeartDisease!;
                            },
                            [
                              MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                              MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                            ],
                            isHorizontal: true,
                            isSelectDefaultValue: controller.hasChronicHeartDisease
                        ),
                      ],
                    ),
                    Obx(() => Visibility(
                      visible: controller.showChronicHeartDiseaseDurationInput.isTrue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'label_duration'.tr,
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: CMEDBirthDatePicker(
                              hint: CustomDateUtils.format(10102020),
                              onDateSelect: (DateTime date) {
                                controller.chronicHeartDiseaseDurationDateController.text = date.toString();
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CMEDRadioButton(
                            (data) {
                              controller.hasChronicStrke = data.value == YesNoEnum.YES.value ?  true : false;
                              controller.showChronicStrkeDurationInput.value = controller.hasChronicStrke!;
                            },
                            [
                              MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                              MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                            ],
                            isHorizontal: true,
                            isSelectDefaultValue: controller.hasChronicStrke
                        ),
                      ],
                    ),
                    Obx(() => Visibility(
                      visible: controller.showChronicStrkeDurationInput.isTrue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'label_duration'.tr,
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: CMEDBirthDatePicker(
                              hint: CustomDateUtils.format(10102020),
                              onDateSelect: (DateTime date) {
                                controller.chronicStrkeDurationDateController.text = date.toString();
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CMEDRadioButton(
                            (data) {
                              controller.hasChronicCancer = data.value == YesNoEnum.YES.value ?  true : false;
                              controller.showChronicCancerDurationInput.value = controller.hasChronicCancer!;
                            },
                            [
                              MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                              MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                            ],
                            isHorizontal: true,
                            isSelectDefaultValue: controller.hasChronicCancer
                        ),
                      ],
                    ),
                    Obx(() => Visibility(
                      visible: controller.showChronicCancerDurationInput.isTrue,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'label_duration'.tr,
                            style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: CMEDBirthDatePicker(
                              hint: CustomDateUtils.format(10102020),
                              onDateSelect: (DateTime date) {
                                controller.chronicCancerDurationDateController.text = date.toString();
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CMEDRadioButton(
                            (data) {
                              controller.hasChronicDisability = data.value == YesNoEnum.YES.value ?  true : false;
                              controller.showChronicDisabilityDurationInput.value = controller.hasChronicDisability!;
                            },
                            [
                              MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                              MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                            ],
                            isHorizontal: true,
                            isSelectDefaultValue: controller.hasChronicDisability
                        ),
                      ],
                    ),
                    Obx(() => Visibility(
                      visible: controller.showChronicDisabilityDurationInput.isTrue,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: CMEDCheckbox(
                                  false,
                                  label: 'Vision',
                                  textColor: CMEDColor.primaryColor,
                                  textSize: 16,
                                  onChecked: (checked) {

                                  },
                                ),
                              ),
                              Flexible(
                                child: CMEDCheckbox(
                                  false,
                                  label: 'Hearing',
                                  textColor: CMEDColor.primaryColor,
                                  textSize: 16,
                                  onChecked: (checked) {

                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: CMEDCheckbox(
                                  false,
                                  label: 'Speech',
                                  textColor: CMEDColor.primaryColor,
                                  textSize: 16,
                                  onChecked: (checked) {

                                  },
                                ),
                              ),
                              Flexible(
                                child: CMEDCheckbox(
                                  false,
                                  label: 'Physical\nDisability',
                                  textColor: CMEDColor.primaryColor,
                                  textSize: 16,
                                  onChecked: (checked) {

                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: CMEDCheckbox(
                                  false,
                                  label: 'Mental',
                                  textColor: CMEDColor.primaryColor,
                                  textSize: 16,
                                  onChecked: (checked) {

                                  },
                                ),
                              ),
                              Flexible(
                                child: CMEDCheckbox(
                                  false,
                                  label: 'Autism',
                                  textColor: CMEDColor.primaryColor,
                                  textSize: 16,
                                  onChecked: (checked) {

                                  },
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Flexible(
                                child: CMEDCheckbox(
                                  false,
                                  label: 'Paralysis',
                                  textColor: CMEDColor.primaryColor,
                                  textSize: 16,
                                  onChecked: (checked) {

                                  },
                                ),
                              ),
                              Flexible(
                                child: CMEDCheckbox(
                                  false,
                                  label: 'Other',
                                  textColor: CMEDColor.primaryColor,
                                  textSize: 16,
                                  onChecked: (checked) {

                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )),
                  ],
                ),
              ),


              const SizedBox(
                height: 16.0,
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                      child: CMEDWhiteElevatedButton(
                        'label_save'.tr, () => {

                        },
                      ),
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
      ),
    );
  }
}
