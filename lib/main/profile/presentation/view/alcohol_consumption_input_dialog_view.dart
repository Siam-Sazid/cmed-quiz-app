import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/date_utils.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_birth_date_picker.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../controller/lifestyle_profile_controller.dart';

class AlcoholConsumptionInputDialogView extends GetView<LifeStyleProfileController> {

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
              child: Obx(()=>
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 8.0,
                    ),
                    AlcoholConsumptionSelectItem(label: 'label_non_drinker'.tr, selectedIndexId: 0, controller: controller),
                    AlcoholConsumptionSelectItem(label: 'label_drinker'.tr, selectedIndexId: 1, controller: controller),
                    Visibility(
                      visible: controller.alcoholConsumptionSelectedItemIndex.value == 1,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                        child: CMEDBirthDatePicker(
                          hint: controller.alcoholConsumptionDateController.text.isEmpty ? 'label_start_date'.tr : controller.alcoholConsumptionDateController.text ,
                          onDateSelect: (DateTime date) {
                            controller.alcoholConsumptionDateController.text = CustomDateUtils.format(date.millisecondsSinceEpoch);
                          },
                        ),
                      ),
                    ),
                    Visibility(
                      visible: controller.alcoholConsumptionSelectedItemIndex.value == 1,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: CMEDTextField(
                          'label_others'.tr,
                          textEditingController: controller.alcoholConsumptionDateOthersController,
                          //onSaved: (value){
                          //},
                          //keyboardType: keyboardType,
                          //inputFormatters: inputFormatters,
                        ),
                      ),
                    )
                  ],
                )
              ),
            ),
            const SizedBox(
              height: 16.0,
            ),
            Obx(() => Visibility(visible: controller.isLoading.value,
                child: const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,))
            )),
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
                        controller.updateAlcoholConsumptionLifestyleProfile()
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

Widget AlcoholConsumptionSelectItem({required String label,required int selectedIndexId, required LifeStyleProfileController controller}) {
  
  return Container(
    color: controller.alcoholConsumptionSelectedItemIndex.value == selectedIndexId ? CMEDColor.selectedItemColor : CMEDColor.whiteColor,
    padding: const EdgeInsets.all(8.0),
    margin: const EdgeInsets.symmetric(horizontal: 12),
    child: InkWell(
      onTap: () => {
        controller.alcoholConsumptionSelectedItemIndex.value = selectedIndexId,
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(1.0),
              child: Text(
                label,
                style: CMEDTextUtils.listItemTextStyle,
                textAlign: TextAlign.center,
              ),
            ),
          ),

        ],
      ),
    ),
  );
}
