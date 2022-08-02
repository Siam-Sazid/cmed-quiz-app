import 'package:cmed_user_app_flutter/main/healthscreening/presentation/controller/bp_input_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_text_field.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../../../auth/login/domain/dto/user_dto.dart';

class BpInputPage extends GetView<BpInputController> {
  static String PATH = '/bp_input_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Blood Pressure",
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
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2.0),
                        child: Text(
                          'input_label_systolic_bp'.tr,
                          style: CMEDTextUtils.inputTextLabelStyle,
                        ),
                      ),
                      CMEDTextField('input_hint_systolic_bp'.tr),
                      const SizedBox(
                        height: 4,
                      ),
                      Text('input_label_diastolic_bp'.tr,
                          style: CMEDTextUtils.inputTextLabelStyle),
                      CMEDTextField('input_hint_systolic_bp'.tr),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        'input_label_pulse_rate'.tr,
                        style: CMEDTextUtils.inputTextLabelStyle,
                      ),
                      CMEDTextField('input_hint_bpm'.tr),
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
                      'label_enter'.tr,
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
