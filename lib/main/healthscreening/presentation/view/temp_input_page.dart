import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_text_field.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../../../healthrecord/presentation/view/screening_report_details.dart';
import '../controller/temp_input_controller.dart';

class TempInputPage extends GetView<TempInputController> {
  static String PATH = '/temp_input_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: controller.screeningReportFormKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              CMEDHeaderWithBack(
                "Body Temperature",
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
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(
                              width: 2,
                            ),
                            Expanded(
                                flex: 7,
                                child: Text('title_measurement_in_°F'.tr,
                                    style: const TextStyle(
                                        color: CMEDColor.blackColor,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold))),
                            const SizedBox(
                              width: 8,
                            ),
                            Expanded(
                              flex: 1,
                              child: SvgPicture.asset(
                                width: 42,
                                "assets/images/measurement/icon_reverse.svg",
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                          child: Text(
                            'input_label_temp'.tr,
                            style: CMEDTextUtils.inputTextLabelStyle,
                          ),
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        CMEDTextField('input_hint_temp'.tr,
                            inputType: TextInputType.number,
                            textEditingController: controller.temperatureEditTextController,
                            onSaved: (value) {}, onValidator: (value) {
                              return controller.validateTemperatureInput(value!);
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
                              controller.sendMeasurement(),
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  Obx(() {
                    if (controller.isSuccess.value) {
                      Future.delayed(Duration.zero, () async {
                        Get.toNamed(ScreeningReportDetails.PATH, arguments: [
                          {"screeningReport": controller.screeningReport.value}
                        ]);
                      });
                    }
                    return Visibility(
                        visible: controller.isLoading.value,
                        child:
                            const Center(child: CircularProgressIndicator()));
                  }),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
