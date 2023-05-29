import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/bp_device_connection_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/screen_enum.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_button.dart';
import 'package:cmed_user_app_flutter/widget/device/cmed_device_connection_view.dart';
import 'package:cmed_user_app_flutter/widget/device/cmed_measurement_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../../widget/cmed_primary_elevated_button.dart';
import '../../../../../widget/device/cmed_measurement_running_message.dart';
import '../../../../healthrecord/presentation/view/screening_report_result_details.dart';

class BpDeviceConnectionPage extends GetView<BpDeviceConnectionController> {
  static String PATH = '/bp_device_connection_page';

  const BpDeviceConnectionPage({super.key});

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
                        ScreenEnum.CONNECTED.name,
                    child: Expanded(
                      child: Container(
                        alignment: Alignment.topCenter,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: SvgPicture.asset(
                                  "assets/images/device/bg_device_bluetooth_connected.svg",
                                  semanticsLabel: "label"),
                            ),
                            CMEDDeviceConnectionView(
                                'Wear the cuffs properly',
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
                                    padding:
                                    const EdgeInsets.all(16.0),
                                    child: CMEDWhiteElevatedButton(
                                        'label_start'.tr,
                                            () => {
                                          controller
                                              .startMeasurement()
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
                    visible: controller.screen_status.value ==
                        ScreenEnum.MEASURING.name,
                    child: Column(
                      children: [
                        Expanded(
                            child: Center(
                              child: Text(
                                controller.pressure.value,
                                style: const TextStyle(
                                    color: CMEDColor.colorDarkGreen,
                                    fontSize: 36,
                                    fontWeight: FontWeight.bold),
                              ),
                            )),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: CMEDMeasurementRunningMessage(
                              'Please wait while taking measurement'),
                        )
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
                              Expanded(
                                  child: Center(
                                    child: Text(
                                      controller.pressure.value,
                                      style: const TextStyle(
                                          color: CMEDColor.colorDarkGreen,
                                          fontSize: 36,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  )),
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
                                  color:
                                  CMEDColor.blackColor.withAlpha(70),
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
                                      'label_measurement_store_warning'
                                          .tr,
                                      textAlign: TextAlign.center,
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
                                          child:
                                          CMEDPrimaryElevatedButton(
                                            'yes'.tr,
                                                () => {
                                              controller
                                                  .sendBpAndPulseMeasurement()
                                            },
                                            buttonBgColor:
                                            Colors.green,
                                            fontSize: 14,
                                            fontWeight:
                                            FontWeight.bold,
                                            height: 42,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Expanded(
                                          child:
                                          CMEDPrimaryElevatedButton(
                                            'no'.tr,
                                                () => {
                                              controller.screen_status
                                                  .value =
                                                  ScreenEnum
                                                      .CONNECTED.name,
                                            },
                                            buttonBgColor: Colors.red,
                                            fontSize: 14,
                                            fontWeight:
                                            FontWeight.bold,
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
                            child: CircularProgressIndicator()));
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
