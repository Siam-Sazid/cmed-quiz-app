import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../controller/prescription_details_controller.dart';

class PrescriptionDetails extends GetView<PrescriptionDetailsController> {
  static String PATH = '/prescription_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Prescription",
              UserDTO(),
              onClickAction: () => {
                debugPrint("Family member  from  Prescription"),
              },
            ),
            const SizedBox(
              height: 8,
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4.0, horizontal: 6.0),
                        child: CMEDWhiteIconElevatedButton(
                            'label_download'.tr,
                            () => {},
                            Icons.calendar_today_outlined))),
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4.0, horizontal: 6.0),
                        child: CMEDWhiteIconElevatedButton(
                            'label_share'.tr, () => {}, Icons.share))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
