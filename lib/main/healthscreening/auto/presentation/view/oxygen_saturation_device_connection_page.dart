import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/oxygen_saturation_device_connection_controller.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:cmed_user_app_flutter/widget/device/cmed_device_connection_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_primary_elevated_button.dart';
import '../../../../../widget/device/cmed_measurement_button.dart';
import '../../../../../widget/device/cmed_measurement_running_message.dart';
import '../../../../healthrecord/presentation/view/screening_report_result_details.dart';
import '../../screen_enum.dart';

class OxygenSaturationDeviceConnectionPage
    extends GetView<OxygenSaturationDeviceConnectionController> {
  static String PATH = '/oxygen_saturation_device_connection_page';

  const OxygenSaturationDeviceConnectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
              'label_connecting_device'.tr,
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
                        visible: controller.screenStatus.value ==
                                ScreenEnum.CONNECT.name ||
                            controller.screenStatus.value ==
                                ScreenEnum.DEVICE_NOT_FOUND.name ||
                            controller.screenStatus.value ==
                                ScreenEnum.CONNECTING.name ||
                            controller.screenStatus.value ==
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
                        visible: controller.screenStatus.value ==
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
                        visible: controller.screenStatus.value ==
                            ScreenEnum.CONNECTED.name,
                        child: Expanded(
                          child: Container(
                            alignment: Alignment.topCenter,
                            child: Column(
                              children: [
                                const Spacer(),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Image.asset(
                                    "assets/images/device/img_instruction_spo2.png",
                                  ),
                                ),
                                const Spacer(),
                                CMEDDeviceConnectionView(
                                    'Insert your finger',
                                    'Your device is connected and ready to use',
                                    const Icon(
                                      Icons.bluetooth,
                                      color: CMEDColor.textFieldIconColor,
                                      size: 32,
                                    )),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: CMEDWhiteElevatedButton(
                                            'label_start'.tr,
                                            () => {
                                                  controller.startMeasurement()
                                                }),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: controller.screenStatus.value ==
                            ScreenEnum.CONNECTED.name,
                        child: Expanded(
                          child: Container(
                            alignment: Alignment.topCenter,
                            child: Column(
                              children: [
                                const Spacer(),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Image.asset(
                                    "assets/images/device/img_instruction_spo2.png",
                                  ),
                                ),
                                const Spacer(),
                                CMEDDeviceConnectionView(
                                    'Insert your finger',
                                    'Your device is connected and ready to use',
                                    const Icon(
                                      Icons.bluetooth,
                                      color: CMEDColor.textFieldIconColor,
                                      size: 32,
                                    )),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: CMEDWhiteElevatedButton(
                                            'label_start'.tr,
                                            () => {
                                                  controller.startMeasurement()
                                                }),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: controller.screenStatus.value ==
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
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CMEDMeasurementRunningMessage(
                                  'Please wait while taking measurement'),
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
                                          controller.screenStatus.value = ScreenEnum.RESULT_FOUND.name
                                        }),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Visibility(
                        visible: controller.screenStatus.value ==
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
                                                          .screenStatus.value =
                                                      ScreenEnum.CONNECTED.name,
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
