import 'package:cmed_user_app_flutter/main/healthscreening/presentation/controller/measurement_selected_options_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/item_measurement_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import 'bp_input_page.dart';

class MeasurementSelectedOptionsPage extends GetView<MeasurementSelectedOptionsController> {
  static String PATH = '/measurement_selected_options_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
             children: [
               const SizedBox(
                 height: 8,
               ),
             ItemMeasurementCard(
             'Blood Pressure',
             "assets/images/measurement/bp.svg",
               onClickAction: () => {
                 // debugPrint("ItemHealthRecordHome click"),
                 Get.toNamed(BpInputPage.PATH),
               },
             ),
               const SizedBox(
                 height: 8,
               ),
               ItemMeasurementCard(
                 'Blood Glucose',
                 "assets/images/measurement/glucose.svg",
               ),
               ItemMeasurementCard(
                 'Oxygen Saturation',
                 "assets/images/measurement/oxygen.svg",
               ),
             ],

        ),
           const SizedBox(height: 8,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                const SizedBox(
                  height: 8,
                ),
                ItemMeasurementCard(
                  'Body Temp.',
                  "assets/images/measurement/temp.svg",
                ),
                const SizedBox(
                  height: 8,
                ),
                ItemMeasurementCard(
                  'Body Mass Index',
                  "assets/images/measurement/bmi.svg",
                ),
              ],

            ),
          ],
        ),
      ),

    );
  }

}