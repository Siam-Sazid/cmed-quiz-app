import 'package:cmed_user_app_flutter/main/healthscreening/manual/presentation/view/temp_input_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widget/cmed_header_with_back.dart';
import '../controller/measurement_selected_options_controller.dart';
import 'blood_glucose_select_time_period_page.dart';
import 'bmi_input_page.dart';
import 'bp_input_page.dart';
import 'gmp_input_page.dart';
import 'item_measurement_card.dart';
import 'oxygen_saturation_input_page.dart';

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
              'label_health_screening'.tr,
              onClickAction: () => {
                debugPrint("Family member  from  Health Screening"),
              },
            ),
            const SizedBox(
              height: 12,
            ),
            GridView(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              children: [
                ItemMeasurementCard(
                  'label_blood_pressure'.tr,
                  "assets/images/measurement/bp.svg",
                  onClickAction: () => {
                    // debugPrint("ItemHealthRecordHome click"),
                    Get.toNamed(BpInputPage.PATH),
                  },
                ),
                ItemMeasurementCard(
                  'label_blood_glucose'.tr,
                  "assets/images/measurement/glucose.svg",
                  onClickAction: () => {
                    // debugPrint("ItemHealthRecordHome click"),
                    Get.toNamed(BloodGlucoseSelectTimePeriodPage.PATH),
                  },
                ),
                ItemMeasurementCard(
                  'label_oxygen_saturation'.tr,
                  "assets/images/measurement/oxygen.svg",
                  onClickAction: () => {
                    // debugPrint("ItemHealthRecordHome click"),
                    Get.toNamed(OxygenSaturationInputPage.PATH),
                  },
                ),
                ItemMeasurementCard(
                  'label_body_temp'.tr,
                  "assets/images/measurement/temp.svg",
                  onClickAction: () => {
                    // debugPrint("ItemHealthRecordHome click"),
                    Get.toNamed(TempInputPage.PATH),
                  },
                ),
                ItemMeasurementCard(
                    'label_body_mass_index'.tr, "assets/images/measurement/bmi.svg",
                    onClickAction: () => {
                          // debugPrint("ItemHealthRecordHome click"),
                          Get.toNamed(BmiInputPage.PATH),
                        }),
                ItemMeasurementCard(
                    'label_gmp'.tr, "assets/images/measurement/gmp.svg",
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(GmpInputPage.PATH),
                    }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
