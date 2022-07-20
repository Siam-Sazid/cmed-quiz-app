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
              UserDTO(),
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
                              flex: 6,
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
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2.0),
                        child: Text(
                          'input_label_input_height_cm'.tr,
                          style: CMEDTextUtils.inputTextLabelStyle,
                        ),
                      ),
                      CMEDTextField('input_hint_temp'.tr),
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
                            width: 8,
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
                        height: 8,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                              flex: 1,
                              child: Card(
                                color: CMEDColor.datePickerBgColor,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 0),
                                shadowColor: CMEDColor.cardShadowColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(2.0),
                                ),
                                elevation: 2,
                                child: InkWell(
                                  splashColor: CMEDColor.accentBackgroundColor,
                                  onTap: () {
                                    // if(widget.onClickFromDate!=null) {
                                    //   widget.onClickFromDate!();
                                    // }
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14.0, horizontal: 14.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: const [
                                        Text("5 feet",
                                            style: TextStyle(
                                                color: CMEDColor
                                                    .textFieldHintColor,
                                                fontSize: 14)),
                                      ],
                                    ),
                                  ),
                                ),
                              )),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                              flex: 1,
                              child: Card(
                                color: CMEDColor.datePickerBgColor,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 0),
                                shadowColor: CMEDColor.cardShadowColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(2.0),
                                ),
                                elevation: 2,
                                child: InkWell(
                                  splashColor: CMEDColor.accentBackgroundColor,
                                  onTap: () {
                                    // if(widget.onClickToDate!=null) {
                                    //   widget.onClickToDate!();
                                    // }
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14.0, horizontal: 14.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: const [
                                        Text("0 inch",
                                            style: TextStyle(
                                                color: CMEDColor
                                                    .textFieldHintColor,
                                                fontSize: 14)),
                                      ],
                                    ),
                                  ),
                                ),
                              )),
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
                        Get.back(),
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
