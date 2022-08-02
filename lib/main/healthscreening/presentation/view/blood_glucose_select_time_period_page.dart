import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/blood_glucose_input_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_dropdown_view.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_text_field.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../controller/bp_input_controller.dart';

class BloodGlucoseSelectTimePeriodPage extends GetView<BpInputController> {
  static String PATH = '/blood_glucose_select_time_period_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Blood Glucose",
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
                  padding: const EdgeInsets.symmetric(vertical:16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      const SizedBox(
                        height: 4,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14.0),
                        child: Text(
                          'label_select_time_period'.tr,
                          style: CMEDTextUtils.inputTextLabelStyle,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Row(
                        children: [
                          Expanded(child: CMEDDropdownWidget ([DropdownItem('Fasting'),DropdownItem('Random'),DropdownItem('OGTT')],dropdownTitle: 'label_select_time_period'.tr,)),
                        ],
                      ),

                      const SizedBox(
                        height: 4,
                      ),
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
