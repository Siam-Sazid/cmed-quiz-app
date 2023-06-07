
import 'package:cmed_user_app_flutter/main/healthscreening/auto/binding/blood_glucose_auto_select_time_period_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/blood_glucose_auto_input_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/blood_glucose_auto_select_time_period_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/bmi_height_input_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/bp_device_connection_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/oxygen_saturation_device_connection_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widget/cmed_header_with_back.dart';
import '../../../auto/presentation/view/ecg_device_connection_page.dart';
import 'blood_glucose_select_time_period_page.dart';
import 'bmi_input_page.dart';
import 'bp_input_page.dart';
import 'item_measurement_card.dart';
import 'oxygen_saturation_input_page.dart';

class MeasurementSelectedOptionsDevicePage
    extends GetView<MeasurementSelectedOptionsDevicePage> {
  static String PATH = '/measurement_selected_options_device_page';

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
                     debugPrint("ItemHealthRecordHome click"),
                    Get.toNamed(BpDeviceConnectionPage.PATH),
                  },
                ),
                ItemMeasurementCard(
                  'label_blood_glucose'.tr,
                  "assets/images/measurement/glucose.svg",
                  onClickAction: () => {
                    Get.toNamed(BloodGlucoseAutoSelectTimePeriodPage.PATH)
                    // debugPrint("ItemHealthRecordHome click"),

                  },
                ),
                ItemMeasurementCard(
                  'label_oxygen_saturation'.tr,
                  "assets/images/measurement/oxygen.svg",
                  onClickAction: () => {
                    Get.toNamed(OxygenSaturationDeviceConnectionPage.PATH)
                    // debugPrint("ItemHealthRecordHome click"),

                  },
                ),

                ItemMeasurementCard(
                    'label_body_mass_index'.tr, "assets/images/measurement/bmi.svg",
                    onClickAction: () => {
                          // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(BmiHeightInputPage.PATH),
                        }),
                ItemMeasurementCard(
                  'label_ecg'.tr,
                  "assets/images/measurement/ecg.svg",
                  onClickAction: () => {
                    debugPrint("ItemHealthRecordHome click"),
                    Get.toNamed(EcgDeviceConnectionPage.PATH),
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
