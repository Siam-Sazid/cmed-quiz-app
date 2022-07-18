import 'package:cmed_user_app_flutter/main/healthscreening/presentation/controller/measurement_selected_options_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/item_measurement_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../auth/login/presentation/view/login_page.dart';

class MeasurementSelectedOptionsPage extends GetView<MeasurementSelectedOptionsController> {
  static String PATH = '/measurement_selected_options_page';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          color: CMEDColor.backgroundColor,
          margin: const EdgeInsets.all( 10.0),
           child:ListView(
             children: [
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
                    Get.toNamed(LoginPage.PATH),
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

      ),
    );
  }

}