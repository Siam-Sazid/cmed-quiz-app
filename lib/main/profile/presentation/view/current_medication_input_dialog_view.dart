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

class CurrentMedicationInputDialogView extends GetView<MedicalProfileController> {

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
                  'label_current_medications'.tr,
                  style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                ),
                CMEDRadioButton(
                    (data) {
                      controller.isCurrentMedication.value = data.value == YesNoEnum.YES.value ?  true : false;
                    },
                    [
                      MasterDataDTO(labelEn: YesNoEnum.YES.labelEn,labelBn: YesNoEnum.YES.labelBn, value: YesNoEnum.YES.value),
                      MasterDataDTO(labelEn: YesNoEnum.NO.labelEn, labelBn: YesNoEnum.NO.labelBn, value: YesNoEnum.NO.value)
                    ],
                    isHorizontal: true,
                    selectedItemPosition: controller.isCurrentMedication.value == true ? 0 : controller.isCurrentMedication.value == false ? 1 : null,
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 16.0,
          ),

          Obx(()=>
            Visibility(
              visible: controller.isCurrentMedication.value == true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                    controller.currentMedicationMedicineNameFieldWidgetList.length, (index) =>
                    MedicineNameFieldWidgetItem(controller.currentMedicationMedicineNameControllers[index], controller.currentMedicationMedicineDoseTypeControllers[index], controller.currentMedicationMedicineDoseDateControllers[index], index, controller)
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
              visible: controller.isCurrentMedication.value == true,
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                      child: CMEDWhiteElevatedButton('label_add_more'.tr, () => {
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
                        controller.updateCurrentMedicationProfile(),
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
    );
  }
}

Widget MedicineNameFieldWidgetItem(
  TextEditingController medicineNameController,
  TextEditingController medicineDoseTypeController,
  TextEditingController medicineDoseDateController,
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
              '${'label_medicine_name'.tr}*',
              style: CMEDTextUtils.inputTextLabelStyle,
            ),
          ),
          Visibility(
            visible: index != 0,
            child: InkWell(
              child: const Icon(Icons.delete, size: 20, color: Colors.red,),
              onTap: () {
                controller.removeCurrentMedicationItemWidget(index);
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
        'label_type_dose'.tr,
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
          hint: medicineDoseDateController.text.isEmpty ? 'label_start_date'.tr : medicineDoseDateController.text,
          onDateSelect: (DateTime date) {
            medicineDoseDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
          },
        ),
      ),
      const Divider(height: 1,color: CMEDColor.disableColor,),

    ],
  );
}
