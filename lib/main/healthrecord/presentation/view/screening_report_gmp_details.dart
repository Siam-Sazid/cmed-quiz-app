import 'package:cmed_user_app_flutter/main/home/presentation/view/home_page.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';

import '../../../../widget/cmed__screening_result_header.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../healthscreening/manual/presentation/view/measurement_selected_options_device_page.dart';
import '../controller/screening_report_details_controller.dart';
import '../controller/screening_report_gmp_details_controller.dart';

class ScreeningReportGmpDetails extends GetView<ScreeningReportGmpDetailsController> {
  static String PATH = '/screening_report_gmp_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDScreeningResultHeader(
              'label_screening_report'.tr,
              onClickAction: () => {
                debugPrint("Screening Report"),
              },
            ),
            const SizedBox(
              height: 4,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              const Spacer(),
                              const Icon(
                                Icons.calendar_today_outlined,
                                color: CMEDColor.primaryColor,
                              ),
                              Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    "${'label_service_date'.tr}${CustomDateUtils.format(controller.screeningReportHfa.value.measuredAt)}",
                                    style: CMEDTextUtils.header1TextStyle,
                                  )),
                              const Spacer(),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: Text(
                                        'Growth Monitoring and Promotion',
                                        style: CMEDTextUtils.header1TextStyle,
                                      )
                                  ),
                                  const Divider(
                                    height: 1,
                                    color: CMEDColor.primaryColor,
                                  ),
                                  const SizedBox(height: 20,),

                                  //height
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            0, 8, 8, 8),
                                        child: Container(
                                            width: 116,
                                            height: 116,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(120),
                                                border: Border.all(
                                                    color: Color(controller
                                                        .screeningReportHfa.value
                                                        .getColorCode()),
                                                    width: 4.0,
                                                    style: BorderStyle.solid)),
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              children: [
                                                const Spacer(),
                                                SvgPicture.asset(
                                                    width: 40,
                                                    height: 40,
                                                    'assets/images/measurement/gmp.svg'),
                                                Padding(
                                                  padding:
                                                  const EdgeInsets.all(8),
                                                  child: SizedBox(
                                                    height: 20,
                                                    // child: Marquee(
                                                    //   crossAxisAlignment:
                                                    //   CrossAxisAlignment
                                                    //       .center,
                                                    //   text:
                                                    //   '${controller.screeningReportHfa.value.getStatus()}',
                                                    //   blankSpace: 20,
                                                    //   pauseAfterRound:
                                                    //   const Duration(
                                                    //       seconds: 2),
                                                    // ),
                                                  ),
                                                ),
                                                const Spacer(),
                                              ],
                                            )),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                                padding: const EdgeInsets.all(4),
                                                child: Text(
                                                  "${'label_height'.tr}: ${controller.screeningReportHfa.value.getValue1()}",
                                                  style: CMEDTextUtils.measurementResultValueStyle,
                                                )
                                            ),
                                            Padding(
                                                padding: const EdgeInsets.all(8),
                                                child: Text(
                                                  controller.screeningReportHfa.value
                                                      .getAdviceAndSuggestion() ??
                                                      "",
                                                )
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                  const Divider(
                                    height: 1,
                                    color: CMEDColor.primaryColor,
                                  ),
                                  const SizedBox(height: 20,),

                                  //weight
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            0, 8, 8, 8),
                                        child: Container(
                                            width: 116,
                                            height: 116,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                BorderRadius.circular(120),
                                                border: Border.all(
                                                    color: Color(controller
                                                        .screeningReportWfa.value
                                                        .getColorCode()),
                                                    width: 4.0,
                                                    style: BorderStyle.solid)),
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              children: [
                                                const Spacer(),
                                                SvgPicture.asset(
                                                    width: 40,
                                                    height: 40,
                                                    'assets/images/measurement/gmp.svg'),
                                                Padding(
                                                  padding:
                                                  const EdgeInsets.all(8),
                                                  child: SizedBox(
                                                    height: 20,
                                                    // child: Marquee(
                                                    //   crossAxisAlignment:
                                                    //   CrossAxisAlignment
                                                    //       .center,
                                                    //   text:
                                                    //   '${controller.screeningReportWfa.value.getStatus()}',
                                                    //   blankSpace: 20,
                                                    //   pauseAfterRound:
                                                    //   const Duration(
                                                    //       seconds: 2),
                                                    // ),
                                                  ),
                                                ),
                                                const Spacer(),
                                              ],
                                            )),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                                padding: const EdgeInsets.all(4),
                                                child: Text(
                                                  "${'label_weight'.tr}: ${controller.screeningReportWfa.value.getValue1()}",
                                                  style: CMEDTextUtils.measurementResultValueStyle,
                                                )
                                            ),
                                            Padding(
                                                padding: const EdgeInsets.all(8),
                                                child: Text(
                                                  controller.screeningReportWfa.value
                                                      .getAdviceAndSuggestion() ??
                                                      "",
                                                )
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Obx(
                              () => Visibility(
                              visible: controller.isLoading.isTrue,
                              child: const CircularProgressIndicator(
                                color: CMEDColor.colorGreen,
                              )),
                        ),
                      ],
                    ),
                    /*Row(
                      children: [
                        Expanded(
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12.0),
                                child: CMEDWhiteIconElevatedButton(
                                    'label_download'.tr,
                                        () => {controller.download()},
                                    Icons.calendar_today_outlined))),
                        Expanded(
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12.0),
                                child: CMEDWhiteIconElevatedButton(
                                    'label_share'.tr,
                                        () => {controller.shareFile()},
                                    Icons.share))),
                      ],
                    ),*/
                    const SizedBox(
                      height: 12,
                    ),
                    Row(
                      children: [
                        Expanded(
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                child: CMEDWhiteIconElevatedButton(
                                    'label_take_another_measurement'.tr,
                                        () => {
                                      if (controller.isAuto.isTrue)
                                        {
                                          Get.offNamedUntil(
                                              MeasurementSelectedOptionsDevicePage
                                                  .PATH,
                                                  (route) => route.isFirst),
                                        }
                                      else
                                        {
                                          Get.back(),
                                        }
                                    },
                                    Icons.refresh_outlined))),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                            child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                child: CMEDWhiteIconElevatedButton(
                                    'label_go_to_home'.tr,
                                        () => {
                                      Get.offAllNamed(HomePage.PATH),
                                    },
                                    Icons.home))),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
