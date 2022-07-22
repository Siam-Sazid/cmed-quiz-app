

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../controller/screening_report_details_controller.dart';

class ScreeningReportDetails extends GetView<ScreeningReportDetailsController> {
  static String PATH = '/prescription_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_screening_report'.tr,
              UserDTO(),
              onClickAction: () => {
                debugPrint("Screening Report"),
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
                            vertical: 12.0, horizontal: 12.0),
                        child: CMEDWhiteIconElevatedButton('label_download'.tr,
                                () => {}, Icons.calendar_today_outlined))),
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4.0, horizontal: 12.0),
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