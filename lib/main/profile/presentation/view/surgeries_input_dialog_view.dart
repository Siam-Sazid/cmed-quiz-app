import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../enum/yes_no_enum.dart';
import '../../../../utils/date_utils.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_birth_date_picker.dart';
import '../../../../widget/cmed_radio_button.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/medical_profile_controller.dart';

class SurgeriesInputDialogView extends GetView<MedicalProfileController> {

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
                    '${'label_surgery'.tr}?',
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  CMEDRadioButton(
                      (data) {
                        controller.hasSurgeries.value = data.value == YesNoEnum.YES.value ?  true : false;
                      },
                      [
                        MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                        MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                      ],
                      isHorizontal: true,
                      selectedItemPosition: controller.hasSurgeries.value == true ? 0 : controller.hasSurgeries.value == false ? 1 : null,
                  ),

                ],
              ),
            ),
            const SizedBox(
              height: 16.0,
            ),

            Obx(()=>
                Visibility(
                  visible: controller.hasSurgeries.value == true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(
                        controller.surgeryFieldWidgetList.length, (index) =>
                        SurgeryFieldWidgetItem(controller.surgeryDateControllers[index], controller.surgeryNameControllers[index], index, controller)
                    ).toList(),
                  ),
                )
            ),

            //add more button
            const SizedBox(
              height: 8.0,
            ),
            Obx(()=>
                Visibility(
                  visible: controller.hasSurgeries.value == true,
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                          child: CMEDWhiteElevatedButton('label_add_more'.tr, () => {
                            controller.addSurgeryItemWidget(),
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
                      controller.updateSurgeryProfile()
                      }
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

Widget SurgeryFieldWidgetItem(
    TextEditingController surgeryDateController,
    TextEditingController surgeryNameController,
    int index,
    MedicalProfileController controller) {

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(
        height: 8.0,
      ),
      Row(
        children: [
          Expanded(
            child: Text(
              '${'label_surgery_date'.tr}*',
              style: CMEDTextUtils.inputTextLabelStyle,
            ),
          ),
          Visibility(
              visible:index != 0,
              child: InkWell(
                child: const Icon(Icons.delete, size: 20, color: Colors.red,),
                onTap: () {
                  controller.removeSurgeryItemWidget(index);
                },
              )
          )
        ],
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: CMEDBirthDatePicker(
          hint: surgeryDateController.text.isEmpty ? 'label_select_date'.tr : surgeryDateController.text,
          onDateSelect: (DateTime date) {
            surgeryDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
          },
        ),
      ),


      const SizedBox(
        height: 8.0,
      ),
      Text(
        'label_name_of_surgery'.tr,
        style: CMEDTextUtils.inputTextLabelStyle,
      ),
      CMEDTextField(
        'label_type_name'.tr,
        textEditingController: surgeryNameController,
        //onValidator: onValidator,
        //onSaved: onSaved,
        //keyboardType: keyboardType,
        //inputFormatters: inputFormatters,
      ),

      const Divider(height: 1,color: CMEDColor.disableColor,),

    ],
  );
}
