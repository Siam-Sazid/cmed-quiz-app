import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../enum/injury_type_enum.dart';
import '../../../../../enum/yes_no_enum.dart';
import '../../../../../utils/date_utils.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_birth_date_picker.dart';
import '../../../../../widget/cmed_radio_button.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/medical_profile_controller.dart';

class InjuriesInputDialogView extends GetView<MedicalProfileController> {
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
                  'label_previous_injury'.tr,
                  style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                ),
                CMEDRadioButton(
                  (data) {
                    controller.hasPreviousInjuries.value =
                        data.value == YesNoEnum.YES.value ? true : false;
                  },
                  [
                    MasterDataDTO(
                        labelEn: YesNoEnum.YES.labelEn,
                        labelBn: YesNoEnum.YES.labelBn,
                        value: YesNoEnum.YES.value),
                    MasterDataDTO(
                        labelEn: YesNoEnum.NO.labelEn,
                        labelBn: YesNoEnum.NO.labelBn,
                        value: YesNoEnum.NO.value)
                  ],
                  isHorizontal: true,
                  selectedItemPosition:
                      controller.hasPreviousInjuries.value == true
                          ? 0
                          : controller.hasPreviousInjuries.value == false
                              ? 1
                              : null,
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 16.0,
          ),

          Obx(() => Visibility(
              visible: controller.hasPreviousInjuries.value == true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                    controller.previousInjuryFieldWidgetList.length,
                    (index) => PreviousInjuryFieldWidgetItem(
                        controller.previousInjuryDateControllers[index],
                        controller.previousInjuryTypeControllers[index],
                        controller.previousInjuryDescriptionControllers[index],
                        index,
                        controller)).toList(),
              ))),

          //add more button
          const SizedBox(
            height: 8.0,
          ),
          Obx(
            () => Visibility(
              visible: controller.hasPreviousInjuries.value == true,
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 0.0, horizontal: 2.0),
                      child: CMEDWhiteElevatedButton(
                          'label_add_more'.tr,
                          () => {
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
          Obx(() => Visibility(
              visible: controller.isLoading.value,
              child: const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,)))),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 0.0, horizontal: 2.0),
                  child: CMEDWhiteElevatedButton('label_save'.tr,
                      () => {controller.updateInjuryProfile()}),
                ),
              ),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                child: CMEDWhiteElevatedButton(
                  'label_cancel'.tr,
                  () => {Get.back()},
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

Widget PreviousInjuryFieldWidgetItem(
    TextEditingController previousInjuryDateController,
    TextEditingController previousInjuryTypeController,
    TextEditingController previousInjuryDescriptionController,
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
              '${'label_injury_date'.tr}*',
              style: CMEDTextUtils.inputTextLabelStyle,
            ),
          ),
          Visibility(
              visible: index != 0,
              child: InkWell(
                child: const Icon(
                  Icons.delete,
                  size: 20,
                  color: Colors.red,
                ),
                onTap: () {
                  controller.removePreviousInjuryItemWidget(index);
                },
              ))
        ],
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: CMEDBirthDatePicker(
          hint: previousInjuryDateController.text.isEmpty
              ? 'label_select_date'.tr
              : previousInjuryDateController.text,
          onDateSelect: (DateTime date) {
            previousInjuryDateController.text =
                CustomDateUtils.format(date.millisecondsSinceEpoch);
          },
        ),
      ),
      Text(
        '${'label_injury_type'.tr}?*',
        style: CMEDTextUtils.inputTextLabelStyle,
      ),
      CMEDRadioButton(
        (data) {
          previousInjuryTypeController.text = data.value == 0
              ? InjuryTypeEnum.PHYSICAL.name
              : InjuryTypeEnum.CHEMICAL.name;
        },
        [
          MasterDataDTO(
              labelEn: InjuryTypeEnum.PHYSICAL.labelEn,
              labelBn: InjuryTypeEnum.PHYSICAL.labelBn,
              value: InjuryTypeEnum.PHYSICAL.value),
          MasterDataDTO(
              labelEn: InjuryTypeEnum.CHEMICAL.labelEn,
              labelBn: InjuryTypeEnum.CHEMICAL.labelBn,
              value: InjuryTypeEnum.CHEMICAL.value)
        ],
        isHorizontal: true,
        selectedItemPosition: previousInjuryTypeController.text ==
                InjuryTypeEnum.PHYSICAL.name
            ? 0
            : previousInjuryTypeController.text == InjuryTypeEnum.CHEMICAL.name
                ? 1
                : null,
        key: UniqueKey(),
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
      const Divider(
        height: 1,
        color: CMEDColor.disableColor,
      ),
    ],
  );
}
