import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/blood_glucose_device_connection_controller.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/widget/device/cmed_device_connection_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_primary_elevated_button.dart';
import '../../../../../widget/device/cmed_measurement_pulsator.dart';
import '../../../../../widget/device/cmed_measurement_running_message.dart';
import '../../../../healthrecord/presentation/view/screening_report_result_details.dart';
import '../../screen_enum.dart';

class BloodGlucoseDeviceConnectionPage
    extends GetView<BloodGlucoseDeviceConnectionController> {
  static String PATH = '/blood_glucose_device_connection_page';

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
                            ScreenEnum.CONNECT.name,
                        child: Expanded(
                          child: Container(
                            alignment: Alignment.topCenter,
                            child: Column(
                              children: [
                                const Spacer(),
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Obx(() => SvgPicture.asset(
                                        controller.instructionImageSrc.value,
                                      )),
                                ),
                                Obx(() => CMEDDeviceConnectionView(
                                    controller.instructionTitle.value,
                                    controller.instructionDesc.value,
                                    SvgPicture.asset(
                                      controller.stepImageSrc.value,
                                    ),
                                    indicatorIcon:
                                        controller.indicatorIcon.value,
                                    iconColor: controller.iconColor.value,
                                    isCenterIconOnly:
                                        controller.isCenterIconOnly.value)),
                                const Spacer(),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Visibility(
                        visible: controller.screenStatus.value ==
                            ScreenEnum.MEASURING.name,
                        child: Expanded(
                          child: Center(
                            child: CMEDMeasurementPulsator(
                              'label_measuring'.tr,
                              Icons.speed_outlined,
                            ),
                          ),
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
                                                      ScreenEnum.CONNECT.name,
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
