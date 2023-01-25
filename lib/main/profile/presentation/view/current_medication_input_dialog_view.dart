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

class CurrentMedicationInputDialogView extends GetView<MedicalProfileController> {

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
                    'label_current_medications'.tr,
                    style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CMEDRadioButton(
                          (data) {
                            controller.isCurrentMedication = data.value == YesNoEnum.YES.value ?  true : false;
                            controller.showCurrentMedicationInput.value = controller.isCurrentMedication!;
                          },
                          [
                            MasterDataDTO(labelEn: YesNoEnum.YES.labelEn, value: YesNoEnum.YES.value),
                            MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, value: YesNoEnum.NO.value)
                          ],
                          isHorizontal: true,
                          isSelectDefaultValue: controller.isCurrentMedication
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
                visible: controller.showCurrentMedicationInput.isTrue,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: controller.currentMedicationMedicineNameFieldWidgets,
                ),
              )
            ),

            //add more button
            const SizedBox(
              height: 8.0,
            ),
            Obx(()=>
              Visibility(
                visible: controller.showCurrentMedicationInput.isTrue,
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                        child: CMEDWhiteElevatedButton('Add More', () => {
                          controller.addCurrentMedicationItemWidget(),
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

Widget generateMedicineNameFieldWidget(
  TextEditingController medicineNameController,
  TextEditingController medicineDoseTypeController,
  TextEditingController medicineDoseDateController,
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
              '${'label_medicine_name'.tr}*',
              style: CMEDTextUtils.inputTextLabelStyle,
            ),
          ),
          Visibility(
            visible: controller.currentMedicationMedicineNameFieldWidgets.isNotEmpty,
            child: InkWell(
              child: const Icon(Icons.delete, size: 20, color: Colors.red,),
              onTap: () {
                controller.removeCurrentMedicationItemWidget(uniqueKey);
              },
            )
          )
        ],
      ),
      CMEDTextField(
        'label_type_name'.tr,
        textEditingController: medicineNameController,
        //onValidator: onValidator,
        //onSaved: onSaved,
        //keyboardType: keyboardType,
        //inputFormatters: inputFormatters,
      ),


      const SizedBox(
        height: 8.0,
      ),
      Text(
        'label_dose'.tr,
        style: CMEDTextUtils.inputTextLabelStyle,
      ),
      CMEDTextField(
        'type_dose'.tr,
        textEditingController: medicineDoseTypeController,
        //onValidator: onValidator,
        //onSaved: onSaved,
        //keyboardType: keyboardType,
        //inputFormatters: inputFormatters,
      ),

      const SizedBox(
        height: 8.0,
      ),
      Text(
        'label_duration'.tr,
        style: CMEDTextUtils.inputTextLabelStyle,
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: CMEDBirthDatePicker(
          hint: CustomDateUtils.format(10102020),
          onDateSelect: (DateTime date) {
            //controller.birthDate = date;
            //controller.ageController.text = "${AgeCalculator.age(date).years}";
            medicineDoseDateController.text = date.toString();
          },
        ),
      ),
      const Divider(height: 1,color: CMEDColor.disableColor,),

    ],
  );
}
