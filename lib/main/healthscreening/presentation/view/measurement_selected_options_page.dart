import 'package:cmed_user_app_flutter/main/healthscreening/presentation/controller/measurement_selected_options_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/item_measurement_card.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/oxygen_saturation_input_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/temp_input_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import 'blood_glucose_select_time_period_page.dart';
import 'bmi_input_page.dart';
import 'bp_input_page.dart';

class MeasurementSelectedOptionsPage
    extends GetView<MeasurementSelectedOptionsController> {
  static String PATH = '/measurement_selected_options_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Health Screening",
              UserDTO(),
              onClickAction: () => {
                debugPrint("Family member  from  Health Screening"),
              },
            ),
            const SizedBox(
              height: 12,
            ),
            Expanded(
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 8,
                        ),
                        ItemMeasurementCard(
                          'Blood',
                          "assets/images/measurement/bp.svg",
                          subTitle: 'Pressure',
                          onClickAction: () => {
                            // debugPrint("ItemHealthRecordHome click"),
                            Get.toNamed(BpInputPage.PATH),
                          },
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        ItemMeasurementCard(
                          'Blood',
                          "assets/images/measurement/glucose.svg",
                          subTitle: 'Glucose',
                          onClickAction: () => {
                            // debugPrint("ItemHealthRecordHome click"),
                            Get.toNamed(BloodGlucoseSelectTimePeriodPage.PATH),
                          },
                        ),
                        ItemMeasurementCard(
                          'Oxygen',
                          "assets/images/measurement/oxygen.svg",
                          subTitle: 'Saturation',
                          onClickAction: () => {
                            // debugPrint("ItemHealthRecordHome click"),
                            Get.toNamed(OxygenSaturationInputPage.PATH),
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 8,
                        ),
                        ItemMeasurementCard(
                          'Body',
                          "assets/images/measurement/temp.svg",
                          subTitle: 'Temp.',
                          onClickAction: () => {
                            // debugPrint("ItemHealthRecordHome click"),
                            Get.toNamed(TempInputPage.PATH),
                          },
                        ),
                        const SizedBox(
                          height: 8,
                        ),
                        ItemMeasurementCard(
                            'Body Mass', "assets/images/measurement/bmi.svg",
                            subTitle: 'Index',
                            onClickAction: () => {
                                  // debugPrint("ItemHealthRecordHome click"),
                                  Get.toNamed(BmiInputPage.PATH),
                                }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
