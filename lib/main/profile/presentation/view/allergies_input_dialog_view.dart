import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../enum/yes_no_enum.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_radio_button.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/medical_profile_controller.dart';

class AllergiesInputDialogView extends GetView<MedicalProfileController> {

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CMEDColor.whiteColor,
      padding: const EdgeInsets.symmetric(horizontal: 4),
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
                  'label_food'.tr,
                  style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                ),

                CMEDRadioButton(
                  (data) {
                    controller.hasAllergiesInFood.value = data.value == YesNoEnum.YES.value ?  true : false;
                  },
                  [
                    MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                    MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                  ],
                  isHorizontal: true,
                  selectedItemPosition: controller.hasAllergiesInFood.value == true ? 0 : controller.hasAllergiesInFood.value == false ? 1 : null,
                ),

                Obx(() => Visibility(
                  visible: controller.hasAllergiesInFood.value == true,
                  child: CMEDTextField(
                    'label_type_name'.tr,
                    textEditingController: controller.allergiesInFoodNameController,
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
                  'label_medicine'.tr,
                  style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                ),

                CMEDRadioButton(
                    (data) {
                      controller.hasAllergiesInMedicine.value = data.value == YesNoEnum.YES.value ?  true : false;
                    },
                    [
                      MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                      MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                    ],
                    isHorizontal: true,
                    selectedItemPosition: controller.hasAllergiesInMedicine.value == true ? 0 : controller.hasAllergiesInMedicine.value == false ? 1 : null,
                ),

                Obx(() => Visibility(
                  visible: controller.hasAllergiesInMedicine.value == true,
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
                CMEDRadioButton(
                    (data) {
                      controller.hasAllergiesInPollen = data.value == YesNoEnum.YES.value ?  true : false;
                    },
                    [
                      MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                      MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                    ],
                    isHorizontal: true ,
                    selectedItemPosition: controller.hasAllergiesInPollen == true ? 0 : controller.hasAllergiesInPollen == false ? 1 : null,
                ),

                const SizedBox(
                  height: 8.0,
                ),
                Text(
                  'label_dust'.tr,
                  style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                ),
                CMEDRadioButton(
                    (data) {
                      controller.hasAllergiesInDust = data.value == YesNoEnum.YES.value ?  true : false;
                    },
                    [
                      MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                      MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                    ],
                    isHorizontal: true ,
                    selectedItemPosition: controller.hasAllergiesInDust == true ? 0 : controller.hasAllergiesInDust == false ? 1 : null,
                ),

                const SizedBox(
                  height: 8.0,
                ),
                Text(
                  'label_mites'.tr,
                  style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                ),
                CMEDRadioButton(
                    (data) {
                      controller.hasAllergiesInMites = data.value == YesNoEnum.YES.value ?  true : false;
                    },
                    [
                      MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                      MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                    ],
                    isHorizontal: true ,
                    selectedItemPosition: controller.hasAllergiesInMites == true ? 0 : controller.hasAllergiesInMites == false ? 1 : null,
                ),

                const SizedBox(
                  height: 8.0,
                ),
                Text(
                  'label_others'.tr,
                  style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                ),
                CMEDRadioButton(
                    (data) {
                      controller.hasAllergiesInOthers.value = data.value == YesNoEnum.YES.value ?  true : false;
                    },
                    [
                      MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                      MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                    ],
                    isHorizontal: true,
                    selectedItemPosition: controller.hasAllergiesInOthers.value == true ? 0 : controller.hasAllergiesInOthers.value == false ? 1 : null,
                ),
                Obx(() => Visibility(
                  visible: controller.hasAllergiesInOthers.value == true,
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
          Obx(() => Visibility(visible: controller.isLoading.value,
              child: const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,))
          )),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                  child: CMEDWhiteElevatedButton('label_save'.tr, () => {
                    controller.updateAllergicProfile()
                  }),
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
    );
  }
}




