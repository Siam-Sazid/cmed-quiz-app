import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../controller/my_health_controller.dart';
import 'item_health_status_left.dart';
import 'item_health_status_right.dart';
import 'item_my_health_measurement.dart';
import 'my_health_details.dart';

class MyHealth extends GetView<MyHealthController> {
  static String PATH = '/my_health';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CMEDHeaderWithBack(
                'label_my_health'.tr,
                LoggedUserDTO(),
                onClickAction: () => {
                  debugPrint("My Health"),
                },
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    Expanded(
                      child: Card(
                        color: CMEDColor.accentBackgroundColor,
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8),
                                child: Text(
                                  'Hello, Eram Noor',
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    color: CMEDColor.primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 24,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    children: [
                                      ItemHealthStatusLeft(
                                          MeasurementDTO(0, '', '', '', 0, '', '')),
                                      const SizedBox(
                                        height: 36,
                                      ),
                                      ItemHealthStatusLeft(
                                          MeasurementDTO(0, '', '', '', 0, '', ''))
                                    ],
                                  ),
                                  const Spacer(),
                                  SvgPicture.asset(
                                      "assets/images/healthrecord/img_human_body.svg"),
                                  const Spacer(),
                                  Column(
                                    children: [
                                      ItemHealthStatusRight(
                                          MeasurementDTO(0, '', '', '', 0, '', '')),
                                      const SizedBox(
                                        height: 36,
                                      ),
                                      ItemHealthStatusRight(
                                          MeasurementDTO(0, '', '', '', 0, '', ''))
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 24,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                        width: 24,
                                        height: 24,
                                        "assets/images/healthrecord/ic_calendar_fill.svg"),
                                    Padding(
                                        padding: const EdgeInsets.all(4),
                                        child: Text(
                                          '28Y',
                                          style: CMEDTextUtils.header1TextStyle,
                                        )),
                                    const Spacer(),
                                    SvgPicture.asset(
                                        width: 24,
                                        height: 24,
                                        "assets/images/healthrecord/ic_weight.svg"),
                                    Padding(
                                        padding: const EdgeInsets.all(4),
                                        child: Text(
                                          '74.1',
                                          style: CMEDTextUtils.header1TextStyle,
                                        )),
                                    const Spacer(),
                                    SvgPicture.asset(
                                        width: 24,
                                        height: 24,
                                        "assets/images/healthrecord/ic_height_scale_fill.svg"),
                                    Padding(
                                        padding: const EdgeInsets.all(4),
                                        child: Text(
                                          '5\'10\'\'',
                                          style: CMEDTextUtils.header1TextStyle,
                                        )),
                                    const Spacer(),
                                    SvgPicture.asset(
                                        width: 24,
                                        height: 24,
                                        "assets/images/healthrecord/ic_blood_group.svg"),
                                    Padding(
                                        padding: const EdgeInsets.all(4),
                                        child: Text(
                                          'A+',
                                          style: CMEDTextUtils.header1TextStyle,
                                        )),
                                    const Spacer(),
                                    SvgPicture.asset(
                                        width: 24,
                                        height: 24,
                                        "assets/images/healthrecord/ic_pulse_fill.svg"),
                                    Padding(
                                        padding: const EdgeInsets.all(4),
                                        child: Text(
                                          '83',
                                          style: CMEDTextUtils.header1TextStyle,
                                        )),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 24,
                              ),
                              Obx(() => ListView.builder(
                                shrinkWrap: true,
                                primary: false,
                                itemCount: controller.measurementList.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return ItemMyHealthMeasurement(
                                    controller.measurementList[index],
                                    onClickAction: () => {
                                      Get.toNamed(MyHealthDetails.PATH, arguments: [
                                        {
                                          "screeningReportId":
                                          controller.measurementList[index].id
                                        }
                                      ])
                                    },
                                  );
                                },
                              )),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
