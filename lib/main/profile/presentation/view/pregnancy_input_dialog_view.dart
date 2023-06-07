import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../enum/yes_no_enum.dart';
import '../../../../../utils/date_utils.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_birth_date_picker.dart';
import '../../../../../widget/cmed_radio_button.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/medical_profile_controller.dart';


class PregnancyInputDialogView extends GetView<MedicalProfileController>  {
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
                  '${'label_pregnant'.tr}?',
                  style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                ),
                CMEDRadioButton(
                    (data) {
                      controller.hasPregnancy.value = data.value == YesNoEnum.YES.value ?  true : false;
                    },
                    [
                      MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                      MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                    ],
                    isHorizontal: true,
                    selectedItemPosition: controller.hasPregnancy.value == true ? 0 : controller.hasPregnancy.value == false ? 1 : null,
                ),
                Obx(() => Visibility(
                  visible: controller.hasPregnancy.value == true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 8.0,
                      ),
                      Text(
                        'label_lmp'.tr,
                        style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: CMEDBirthDatePicker(
                          hint: controller.pregnancyLMPDateController.text.isEmpty ? 'label_select_date'.tr : controller.pregnancyLMPDateController.text,
                          onDateSelect: (DateTime date) {
                            controller.pregnancyLMPDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch).toString();
                          },
                        ),
                      ),

                      const SizedBox(
                        height: 8.0,
                      ),
                      Text(
                        'label_edd'.tr,
                        style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: CMEDBirthDatePicker(
                          hint: controller.pregnancyEDDDateController.text.isEmpty ? 'label_select_date'.tr : controller.pregnancyEDDDateController.text,
                          onDateSelect: (DateTime date) {
                            controller.pregnancyEDDDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch).toString();
                          },
                        ),
                      ),
                    ],
                  ),
                )),

                const SizedBox(
                  height: 8.0,
                ),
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
                  child: CMEDWhiteElevatedButton(
                    'label_save'.tr, () => {
                        controller.updatePregnantProfile(),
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
    );
  }
}
