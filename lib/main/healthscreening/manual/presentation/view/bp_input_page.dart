import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../utils/date_utils.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_birth_date_picker.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/dialog/cmed_dialog.dart';
import '../../../../healthrecord/presentation/view/screening_report_result_details.dart';
import '../controller/bp_input_controller.dart';


class BpInputPage extends GetView<BpInputController> {
  static String PATH = '/bp_input_page';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Form(
              key: controller.screeningReportFormKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  CMEDHeaderWithBack(
                    'label_blood_pressure'.tr,
                    onClickAction: () => {
                      debugPrint("Blood Pressure"),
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
                                  controller.bpdateController.text = date.millisecondsSinceEpoch.toString();
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 2.0),
                              child: Text(
                                'input_label_systolic_bp'.tr,
                                style: CMEDTextUtils.inputTextLabelStyle,
                              ),
                            ),
                            CMEDTextField('input_hint_systolic_bp'.tr,
                                keyboardType: TextInputType.number,
                                textEditingController:
                                    controller.systolicController,
                                onSaved: (value) {}, onValidator: (value) {
                              return controller.validateSystolic(value!);
                            }),
                            const SizedBox(
                              height: 4,
                            ),
                            Text('input_label_diastolic_bp'.tr,
                                style: CMEDTextUtils.inputTextLabelStyle),
                            CMEDTextField(
                              'input_hint_systolic_bp'.tr,
                              keyboardType: TextInputType.number,
                              textEditingController:
                                  controller.diastolicController,
                              onSaved: (value) {},
                              onValidator: (value) {
                                return controller.validateDiastolic(value!);
                              },
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              'input_label_pulse_rate'.tr,
                              style: CMEDTextUtils.inputTextLabelStyle,
                            ),
                            CMEDTextField('input_hint_bpm'.tr,
                                keyboardType: TextInputType.number,
                                textEditingController: controller.pulseController,
                                onSaved: (value) {}, onValidator: (value) {
                              return controller.validatePulse(value!);
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 8.0, horizontal: 12.0),
                    child: Stack(
                      children: [
                        Row(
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
                                              controller
                                                  .sendBpAndPulseMeasurement(),
                                            }),
                                },
                              ),
                            ),
                          ],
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
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
