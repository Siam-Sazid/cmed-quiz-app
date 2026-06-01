import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/blood_glucose_auto_select_time_period_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/bmi_height_input_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/bp_device_connection_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/view/oxygen_saturation_device_connection_page.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/manual/presentation/controller/measurement_selected_options_device_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widget/cmed_header_with_back.dart';
import '../../../auto/presentation/view/ecg_device_connection_page.dart';
import 'item_measurement_card.dart';

class MeasurementSelectedOptionsDevicePage
    extends GetView<MeasurementSelectedOptionsDeviceController> {
  static String PATH = '/measurement_selected_options_device_page';

  const MeasurementSelectedOptionsDevicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_health_screening'.tr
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
                if(controller.ageInMonth.value >= 12)
                ItemMeasurementCard(
                  'label_blood_pressure'.tr,
                  "assets/images/measurement/bp.svg",
                  onClickAction: () => {
                    debugPrint("ItemHealthRecordHome click"),
                    Get.toNamed(BpDeviceConnectionPage.PATH),
                  },
                ),

                if (GetPlatform.isAndroid && controller.ageInMonth.value >= 12)
                  ItemMeasurementCard(
                    'label_blood_glucose'.tr,
                    "assets/images/measurement/glucose.svg",
                    onClickAction: () => {
                      Get.toNamed(BloodGlucoseAutoSelectTimePeriodPage.PATH)
                      // debugPrint("ItemHealthRecordHome click"),
                    },
                  ),

                if (GetPlatform.isAndroid)
                  ItemMeasurementCard(
                    'label_oxygen_saturation'.tr,
                    "assets/images/measurement/oxygen.svg",
                    onClickAction: () => {
                      Get.toNamed(OxygenSaturationDeviceConnectionPage.PATH)
                      // debugPrint("ItemHealthRecordHome click"),
                    },
                  ),
                if (GetPlatform.isAndroid && controller.ageInMonth.value >= 24)
                  ItemMeasurementCard('label_body_mass_index'.tr,
                      "assets/images/measurement/bmi.svg",
                      onClickAction: () => {
                            // debugPrint("ItemHealthRecordHome click"),
                            Get.toNamed(BmiHeightInputPage.PATH),
                          }),
                if (GetPlatform.isAndroid)
                  ItemMeasurementCard(
                    'label_ecg'.tr,
                    "assets/images/measurement/ecg.svg",
                    onClickAction: () => {
                      debugPrint("ItemHealthRecordHome click"),
                    //  Get.toNamed(EcgDeviceConnectionPage.PATH),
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
