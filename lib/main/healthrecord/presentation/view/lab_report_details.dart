import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../controller/lab_report_details_controller.dart';

class LabReportDetails extends GetView<LabReportDetailsController> {
  static String PATH = '/lab_report_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_lab_report'.tr,
              LoggedUserDTO(),
              onClickAction: () => {
                debugPrint("Family member  from  Lab Report"),
              },
            ),
            const SizedBox(
              height: 8,
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 8),
                                      child: Text('report_date'.tr,
                                          style: CMEDTextUtils
                                              .itemTitleTextStyle)),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 8),
                                      child: Text('17 July 2021'.tr,
                                          style: CMEDTextUtils
                                              .itemSubtitleTextStyle))
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 8),
                                      child: Text('report_description'.tr,
                                          style: CMEDTextUtils
                                              .itemTitleTextStyle)),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 8),
                                      child: Text('17 July 2021'.tr,
                                          style: CMEDTextUtils
                                              .itemSubtitleTextStyle))
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: const [
                  Expanded(
                    child: Card(
                      child: Center(
                        child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 160),
                            child: Text("Content")),
                      ),
                    ),
                  )
                ],
              ),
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
