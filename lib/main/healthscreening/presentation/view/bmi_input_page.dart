import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_text_field.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../../result/presentation/view/measurement_result_page.dart';
import '../controller/bmi_input_controller.dart';

class BmiInputPage extends GetView<BmiInputController> {
  static String PATH = '/bmi_input_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Bmi",
              LoggedUserDTO(),
              onClickAction: () => {
                debugPrint("Family member  from  Blood Pressure"),
              },
            ),
            const SizedBox(
              height: 12,
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Card(
                shadowColor: CMEDColor.primaryColor,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      const SizedBox(
                        height: 4,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(
                            width: 2,
                          ),
                          Expanded(
                              flex: 7,
                              child: Text('title_measurement_in_feet_inch'.tr,
                                  style: const TextStyle(
                                      color: CMEDColor.blackColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold))),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                            flex: 1,
                            child: SvgPicture.asset(
                              width: 42,
                              "assets/images/measurement/icon_reverse.svg",
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 4,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2.0),
                        child: Text(
                          'input_label_input_height_cm'.tr,
                          style: CMEDTextUtils.inputTextLabelStyle,
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      CMEDTextField('input_hint_temp'.tr),
                      const SizedBox(
                        height: 4,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(
                            width: 2,
                          ),
                          Expanded(
                              flex: 1,
                              child: Text('label_input_height_feet'.tr,
                                  style: const TextStyle(
                                      color: CMEDColor.blackColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold))),
                          const SizedBox(
                            width: 4,
                          ),
                          Expanded(
                              flex: 1,
                              child: Text('label_input_height_inch'.tr,
                                  style: const TextStyle(
                                      color: CMEDColor.blackColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold))),
                        ],
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: CMEDTextField('input_label_hint_height_feet'.tr),
                          ),
                          const SizedBox(
                            width: 4,
                          ),
                          Expanded(
                            flex: 1,
                            child: CMEDTextField('input_label_hint_height_inch'.tr),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteElevatedButton(
                      'label_next'.tr,
                      () => {
                      Get.toNamed(MeasurementResultPage.PATH),
                      },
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
