import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../enum/yes_no_enum.dart';
import '../../../../utils/date_utils.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_birth_date_picker.dart';
import '../../../../widget/cmed_radio_button.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/medical_profile_controller.dart';

class PregnancyInputDialogView extends GetView<MedicalProfileController>  {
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
                    '${'label_pregnant'.tr}?',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                          (data) {
                            controller.hasPregnancy = data.value == YesNoEnum.YES.value ?  true : false;
                            controller.showPregnancyInput.value = controller.hasPregnancy!;
                          },
                          [
                            MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                            MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                          ],
                          isHorizontal: true,
                          isSelectDefaultValue: controller.hasPregnancy
                      ),
                    ],
                  ),
                  Obx(() => Visibility(
                    visible: controller.showPregnancyInput.isTrue,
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
                            hint: CustomDateUtils.format(10102020),
                            onDateSelect: (DateTime date) {
                              controller.pregnancyLMPDateController.text = date.toString();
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
                        CMEDTextField(
                          'label_type_name'.tr,
                          textEditingController: controller.pregnancyEDDNameController,
                          onValidator: (value) {
                            return controller.isRequiredValidator(value!);
                          },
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
    );
  }
}
