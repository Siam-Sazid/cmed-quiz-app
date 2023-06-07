import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/bmi_device_connection_controller.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_primary_elevated_button.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/device/cmed_measurement_button.dart';
import '../../../../../widget/device/cmed_measurement_running_message.dart';
import '../../../../healthrecord/presentation/view/screening_report_result_details.dart';
import '../../screen_enum.dart';

class BmiDeviceConnectionPage extends GetView<BmiDeviceConnectionController> {
  static String PATH = '/bmi_device_connection_page';

  const BmiDeviceConnectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
              'label_bmi'.tr,
              onClickAction: () => {
                debugPrint("Family member  from  Health Screening"),
              },
            ),
            const SizedBox(
              height: 12,
            ),
            Obx(() => Expanded(
                  child: Stack(
                    children: [
                      Visibility(
                        visible: controller.screen_status.value ==
                                ScreenEnum.CONNECT.name ||
                            controller.screen_status.value ==
                                ScreenEnum.DEVICE_NOT_FOUND.name ||
                            controller.screen_status.value ==
                                ScreenEnum.CONNECTING.name ||
                            controller.screen_status.value ==
                                ScreenEnum.DISCONNECTED.name,
                        child: Expanded(
                          child: Center(
                            child: Obx(
                              () => CMEDDeviceConnectionButton(
                                controller.buttonText.value,
                                Icons.bluetooth,
                                () {
                                  controller.connect();
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: controller.screen_status.value ==
                            ScreenEnum.SEARCHING.name,
                        child: Expanded(
                          child: Center(
                            child: Obx(
                                  () => CMEDDeviceConnectionButton(
                                controller.buttonText.value,
                                Icons.bluetooth,
                                    () {
                                  controller.connect();
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: controller.screen_status.value ==
                            ScreenEnum.MEASURING.name,
                        child: Column(
                          children: [
                            Expanded(
                                child: Center(
                              child: Text(
                                controller.reading.value,
                                style: const TextStyle(
                                    color: CMEDColor.colorDarkGreen,
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold),
                              ),
                            )),
                            SvgPicture.asset("assets/images/device/img_bmi_first.svg"),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CMEDMeasurementRunningMessage(
                                  'Place the device on an even horizontal place'),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: CMEDWhiteElevatedButton(
                                        'label_done'.tr,
                                            () => {
                                          controller.stopMeasurement(),
                                          controller.screen_status.value = ScreenEnum.RESULT_FOUND.name
                                        }),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Visibility(
                        visible: controller.screen_status.value ==
                            ScreenEnum.RESULT_FOUND.name,
                        child: Expanded(
                          child: Stack(
                            children: [
                              Column(
                                children: [
                                  Expanded(child: Container()),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: CMEDMeasurementRunningMessage(
                                        'Please wait while taking measurement'),
                                  )
                                ],
                              ),
                              Expanded(
                                  child: Container(
                                decoration: BoxDecoration(
                                  color: CMEDColor.blackColor.withAlpha(70),
                                ),
                              )),
                              Align(
                                alignment: Alignment.center,
                                child: SizedBox(
                                  width: 320,
                                  height: 220,
                                  child: Card(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'label_measurement_store_warning'.tr,
                                          textAlign: TextAlign.center,
                                          style:
                                              CMEDTextUtils.alertTitleTextStyle,
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Text(
                                          controller.getInputText(),
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(
                                          height: 16,
                                        ),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Expanded(
                                              child: CMEDPrimaryElevatedButton(
                                                'yes'.tr,
                                                () => {
                                                  controller.sendMeasurement()
                                                },
                                                buttonBgColor: Colors.green,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                height: 42,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Expanded(
                                              child: CMEDPrimaryElevatedButton(
                                                'no'.tr,
                                                () => {
                                                  controller
                                                          .screen_status.value =
                                                      ScreenEnum.MEASURING.name,
                                                },
                                                buttonBgColor: Colors.red,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                height: 42,
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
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
                            child: const Center(
                                child: CircularProgressIndicator(color: CMEDColor.colorGreen,)));
                      }),
                      // Container(child: Text(""),),
                    ],
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
