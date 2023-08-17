
import 'package:cmed_user_app_flutter/widget/cmed_birth_date_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/dialog/cmed_dialog.dart';
import '../../../../healthrecord/presentation/view/screening_report_result_details.dart';
import '../controller/blood_glucose_input_controller.dart';



class BloodGlucoseInputPage extends GetView<BloodGlucoseInputController> {
  static String PATH = '/blood_glucose_input_page';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        body: SafeArea(
          child: Form(
            key: controller.screeningReportFormKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                CMEDHeaderWithBack(
                  'label_blood_glucose'.tr,
                  onClickAction: () => {
                    debugPrint("Family member  from  Blood Pressure"),
                  },
                ),
                const SizedBox(
                  height: 12,
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Card(
                    shadowColor: CMEDColor.primaryColor,
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          const SizedBox(
                            height: 4,
                          ),
                          Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 2.0),
                            child: Text(
                              'label_select_date'.tr,
                              style: CMEDTextUtils.inputTextLabelStyle,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: CMEDBirthDatePicker(
                              isShowCurrentDate: true,
                              onDateSelect: (DateTime date) {
                                controller.dateController.text = date.millisecondsSinceEpoch.toString();
                              },
                            ),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2.0),
                            child: Text(
                              'input_label_glucose'.tr,
                              style: CMEDTextUtils.inputTextLabelStyle,
                            ),
                          ),
                          CMEDTextField('input_hint_glucose'.tr,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true, ),
                              inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                              textEditingController:
                                  controller.bloodGlucoseEditTextController,
                              onSaved: (value) {}, onValidator: (value) {
                            return controller.validateGlucoseInput(value!);
                          }),
                          const SizedBox(
                            height: 4,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8.0, horizontal: 12.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: CMEDWhiteElevatedButton(
                              'label_enter'.tr,
                              () => {
                                if (controller.isValidInput())
                                  CMEDDialogs.showDoubleButtonDialog(
                                      'label_measurement_store_warning'.tr,
                                      bodyText: controller.getInputText(),
                                      onPositiveButtonClick: () => {
                                            controller.sendMeasurement(),
                                          }),
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Obx(() {
                      if (controller.isSuccess.value) {
                        controller.isSuccess.value = false;
                        Future.delayed(Duration.zero, () async {
                          Get.offNamed(ScreeningReportResultDetails.PATH,
                              arguments: [
                                {
                                  "screeningReport":
                                  controller.screeningReport.value
                                }
                              ]);
                        });
                      }
                      return Visibility(
                          visible: controller.isLoading.value,
                          child:
                          const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,)));
                    }),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
