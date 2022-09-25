import 'dart:io';

import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_header_without_back.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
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
              controller.title.value,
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
                                      child: Text(CustomDateUtils.format(controller.labReport.value.getReportDate()),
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
                                      child: Text("${controller.labReport.value.labName}\n${controller.labReport.value.reportName}".replaceAll("null", ""),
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
            Expanded(
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                child: Center(
                  child: Obx(
                    () => (Stack(
                      children: [
                        Visibility(
                          visible: !controller.isLoading.value &&
                              !controller.isPreviewAvailable.value,
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.warning_amber,
                                  color: CMEDColor.colorYellow,
                                ),
                                Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8),
                                    child: Text("Preview unavailable!"))
                              ],
                            ),
                          ),
                        ),
                        Visibility(
                          visible: !controller.isLoading.value &&
                              controller.isPreviewAvailable.value,
                          child: InkWell(
                            child: Image.file(
                              File(controller.imageUri.value),
                            ),
                            onTap: (){
                              CMEDHeaderWithoutBack.goToFullImageView(controller.imageUri.value,isFile: true);
                            },
                          ),
                        ),
                        Visibility(
                            visible: controller.isLoading.value,
                            child: const Center(
                                child: CircularProgressIndicator()))
                      ],
                    )),
                  ),
                ),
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
                            () => {
                          controller.downloadFile()
                            }, Icons.calendar_today_outlined))),
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4.0, horizontal: 12.0),
                        child: CMEDWhiteIconElevatedButton(
                            'label_share'.tr, () => {
                              controller.share()
                        }, Icons.share))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
