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

class InjuriesInputDialogView extends GetView<MedicalProfileController> {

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
                    'label_previous_injury'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                          (data) {
                            controller.hasPreviousInjuries = data.value == YesNoEnum.YES.value ?  true : false;
                            controller.showPreviousInjuriesInput.value = controller.hasPreviousInjuries!;
                          },
                          [
                            MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                            MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                          ],
                          isHorizontal: true,
                          isSelectDefaultValue: controller.hasPreviousInjuries
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 16.0,
            ),

            Obx(()=>
                Visibility(
                  visible: controller.showPreviousInjuriesInput.isTrue,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: controller.previousInjuryFieldWidgets,
                  ),
                )
            ),

            //add more button
            const SizedBox(
              height: 8.0,
            ),
            Obx(()=>
                Visibility(
                  visible: controller.showPreviousInjuriesInput.isTrue,
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                          child: CMEDWhiteElevatedButton('Add More', () => {
                            controller.addPreviousInjuryItemWidget(),
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
            ),

            //save button
            const SizedBox(
              height: 8.0,
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                    child: CMEDWhiteElevatedButton(
                        'label_save'.tr, () => {

                    }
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

Widget generatePreviousInjuryFieldWidget(
    TextEditingController previousInjuryDateController,
    TextEditingController previousInjuryTypeController,
    TextEditingController previousInjuryDescriptionController,
    Key uniqueKey,
    MedicalProfileController controller) {

  return Column(
    key: uniqueKey,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(
        height: 8.0,
      ),
      Row(
        children: [
          Expanded(
            child: Text(
              'label_injury_date'.tr,
              style: CMEDTextUtils.inputTextLabelStyle,
            ),
          ),
          Visibility(
            visible: controller.previousInjuryFieldWidgets.isNotEmpty,
            child: InkWell(
              child: const Icon(Icons.delete, size: 20, color: Colors.red,),
              onTap: () {
                controller.removePreviousInjuryItemWidget(uniqueKey);
              },
            )
          )
        ],
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: CMEDBirthDatePicker(
          hint: CustomDateUtils.format(10102020),
          onDateSelect: (DateTime date) {
            previousInjuryDateController.text = date.toString();
          },
        ),
      ),

      Text(
        '${'label_injury_type'.tr}*',
        style: CMEDTextUtils.inputTextLabelStyle,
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
              isHorizontal: true,
              isSelectDefaultValue: previousInjuryTypeController.text == 'true'
          ),
        ],
      ),


      const SizedBox(
        height: 8.0,
      ),
      Text(
        'label_description'.tr,
        style: CMEDTextUtils.inputTextLabelStyle,
      ),
      CMEDTextField(
        'label_type_description'.tr,
        textEditingController: previousInjuryDescriptionController,
        //onValidator: onValidator,
        //onSaved: onSaved,
        //keyboardType: keyboardType,
        //inputFormatters: inputFormatters,
      ),

      const Divider(height: 1,color: CMEDColor.disableColor,),

    ],
  );
}
