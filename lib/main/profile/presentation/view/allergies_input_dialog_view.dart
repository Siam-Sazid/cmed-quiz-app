import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../enum/yes_no_enum.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_radio_button.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/medical_profile_controller.dart';

class AllergiesInputDialogView extends GetView<MedicalProfileController> {

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CMEDColor.whiteColor,
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 4),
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
                    'label_medicine'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        (data) {
                          controller.hasAllergiesInMedicine = data.value == YesNoEnum.YES.value ?  true : false;
                          controller.showAllergiesInMedicineNameInput.value = controller.hasAllergiesInMedicine!;
                        },
                        [
                          MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                          MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                        ],
                        isHorizontal: true,
                        isSelectDefaultValue: controller.hasAllergiesInMedicine
                      ),
                    ],
                  ),
                  Obx(() => Visibility(
                    visible: controller.showAllergiesInMedicineNameInput.isTrue,
                    child: CMEDTextField(
                      'label_type_name'.tr,
                      textEditingController: controller.allergiesInMedicineNameController,
                      onValidator: (value) {
                        return controller.isRequiredValidator(value!);
                      },
                      //onSaved: (value){
                      //},
                      //keyboardType: keyboardType,
                      //inputFormatters: inputFormatters,
                    ),
                  )),

                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_pollen'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        (data) {
                          controller.hasAllergiesInPollen = data.value == YesNoEnum.YES.value ?  true : false;
                        },
                        [
                          MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                          MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                        ],
                        isHorizontal: true ,
                        isSelectDefaultValue: controller.hasAllergiesInPollen
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_dust'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        (data) {
                          controller.hasAllergiesInDust = data.value == YesNoEnum.YES.value ?  true : false;
                        },
                        [
                          MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                          MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                        ],
                        isHorizontal: true ,
                        isSelectDefaultValue: controller.hasAllergiesInDust
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_mites'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        (data) {
                          controller.hasAllergiesInMites = data.value == YesNoEnum.YES.value ?  true : false;
                        },
                        [
                          MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                          MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                        ],
                        isHorizontal: true ,
                        isSelectDefaultValue: controller.hasAllergiesInMites
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 8.0,
                  ),
                  Text(
                    'label_others'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                        (data) {
                          controller.hasAllergiesInOthers = data.value == YesNoEnum.YES.value ?  true : false;
                          controller.showAllergiesInOthersNameInput.value = controller.hasAllergiesInOthers!;
                        },
                        [
                          MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                          MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                        ],
                        isHorizontal: true,
                        isSelectDefaultValue: controller.hasAllergiesInOthers
                      ),
                    ],
                  ),
                  Obx(() => Visibility(
                    visible: controller.showAllergiesInOthersNameInput.isTrue,
                    child: CMEDTextField(
                      'label_type_name'.tr,
                      textEditingController: controller.allergiesInOthersNameController,
                      onValidator: (value) {
                        return controller.isRequiredValidator(value!);
                      },
                      //onSaved: (value){
                      //},
                      //keyboardType: keyboardType,
                      //inputFormatters: inputFormatters,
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
                    child: CMEDWhiteElevatedButton('label_save'.tr, () => {
                      controller.updateMedicalProfile()
                    }),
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




