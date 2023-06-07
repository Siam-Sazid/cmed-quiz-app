import 'dart:io';

import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:cmed_user_app_flutter/utils/text_utils.dart';
import 'package:cmed_user_app_flutter/widget/marquee_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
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
            Row(
              children: [
                Expanded(
                  child: Card(
                    margin: const EdgeInsets.all(12),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4, horizontal: 8),
                                    child: Text('report_date'.tr,
                                        style:
                                            CMEDTextUtils.itemTitleTextStyle)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 4, horizontal: 8),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Visibility(
                                        visible: controller.labReport.value.labName != null && controller.labReport.value.labName?.isNotEmpty == true && controller.labReport.value.reportName != null && controller.labReport.value.reportName?.isNotEmpty == true,
                                        child: Text("",
                                            style: CMEDTextUtils
                                                .itemSubtitleTextStyle, textAlign: TextAlign.start,),
                                      ),
                                      Visibility(
                                        visible: controller.labReport.value.doctorName != null && controller.labReport.value.doctorName?.isNotEmpty == true,
                                        child: Text("",
                                            style: CMEDTextUtils
                                                .itemSubtitleTextStyle, textAlign: TextAlign.start,),
                                      ),
                                      Text(
                                          CustomDateUtils.format(controller
                                              .labReport.value
                                              .getReportDate()),
                                          style: CMEDTextUtils
                                              .itemSubtitleTextStyle, textAlign: TextAlign.start,),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4, horizontal: 8),
                                    child: Text('report_description'.tr,
                                        style:
                                            CMEDTextUtils.itemTitleTextStyle)),
                                Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 4, horizontal: 8),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Visibility(
                                          visible: controller.labReport.value.labName != null && controller.labReport.value.labName?.isNotEmpty == true,
                                          child: MarqueeWidget(
                                            child: Text(
                                              "${controller.labReport.value.labName}",
                                              maxLines: 1,
                                              style: CMEDTextUtils
                                                  .itemSubtitleTextStyle, textAlign: TextAlign.start,),
                                          ),),
                                        Text(
                                        "${controller.labReport.value.reportName}".replaceAll("null", ""),
                                        style: CMEDTextUtils
                                            .itemSubtitleTextStyle, textAlign: TextAlign.start,),
                                        Visibility(
                                          visible: controller.labReport.value.doctorName != null && controller.labReport.value.doctorName?.isNotEmpty == true,
                                          child: Text(
                                            "${controller.labReport.value.doctorName}",
                                            maxLines: 1,
                                            style: CMEDTextUtils
                                                .itemSubtitleTextStyle, textAlign: TextAlign.start,),),
                                      ],
                                    ))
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
            Expanded(
              flex: 9,
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                child: Center(
                  child: Obx(
                    () => (Stack(
                      alignment: Alignment.center,
                      children: [
                        Visibility(
                          visible: controller.isLoading.isFalse && controller.isImagePreviewAvailable.isFalse && controller.isPDFPreviewAvailable.isFalse,
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: const [
                                Spacer(),
                                Icon(
                                  Icons.warning_amber,
                                  color: CMEDColor.colorYellow,
                                ),
                                Expanded(
                                  child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 16),
                                      child: Text("Preview unavailable, please download!", textAlign: TextAlign.center,)),
                                ),
                                Spacer()
                              ],
                            ),
                          ),
                        ),
                        Visibility(
                            visible: controller.isLoading.isFalse &&
                                controller.isPDFPreviewAvailable.isTrue,
                            child: PDFView(
                              filePath: controller.fileUri.value,
                              enableSwipe: true,
                              autoSpacing: false,
                              pageFling: true,
                              onRender: (_pages) {
                                debugPrint("_pages:$_pages");
                              },
                              onError: (error) {
                                debugPrint(error.toString());
                              },
                              onPageError: (page, error) {
                                debugPrint('$page: ${error.toString()}');
                              },
                              onViewCreated:
                                  (PDFViewController pdfViewController) {
                                debugPrint(
                                    "pdfViewController:$pdfViewController");
                              },
                            )),
                        Visibility(
                          visible: !controller.isLoading.value &&
                              controller.isImagePreviewAvailable.value,
                          child: InkWell(
                            child: Image.file(
                              File(controller.fileUri.value),
                            ),
                            onTap: () {
                              CMEDHeaderWithoutBack.goToFullImageView(
                                  controller.fileUri.value,
                                  isFile: true);
                            },
                          ),
                        ),
                        Visibility(
                            visible: controller.isLoading.value,
                            child: const Center(
                                child: CircularProgressIndicator(color: CMEDColor.colorGreen,)))
                      ],
                    )),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Row(
              children: [
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12.0, horizontal: 12.0),
                        child: CMEDWhiteIconElevatedButton(
                            'label_download'.tr,
                            () => {controller.downloadFile()},
                            Icons.file_download_outlined))),
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4.0, horizontal: 12.0),
                        child: CMEDWhiteIconElevatedButton('label_share'.tr,
                            () => {controller.share()}, Icons.share))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
