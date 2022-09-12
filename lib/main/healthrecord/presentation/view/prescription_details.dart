import 'dart:io';

import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';

import '../../../../widget/cmed_header_with_back.dart';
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
              onClickAction: () => {
                debugPrint("Family member  from  Prescription"),
              },
            ),
            const SizedBox(
              height: 8,
            ),
            Expanded(
              child: Obx(() =>
                  Stack(
                    alignment: Alignment.center,
                    children: [ Visibility(
                        visible: controller.filePath.value.isNotEmpty,
                        child: PDFView(
                      filePath: File(controller.filePath.value).path,
                      enableSwipe: true,
                      swipeHorizontal: true,
                      autoSpacing: false,
                      pageFling: false,
                      onRender: (_pages) {
                      },
                      onError: (error) {
                        print(error.toString());
                      },
                      onPageError: (page, error) {
                        print('$page: ${error.toString()}');
                      },
                      onViewCreated: (PDFViewController pdfViewController) {

                      },
                    )),
                      Visibility(
                          visible: controller.isLoading.value,
                          child: const CircularProgressIndicator())
                    ]
                  ),
              ),
            ),
            Row(
              children: [
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12.0, horizontal: 12.0),
                        child: CMEDWhiteIconElevatedButton('label_download'.tr,
                            () {
                          controller.download();
                            }, Icons.calendar_today_outlined))),
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4.0, horizontal: 12.0),
                        child: CMEDWhiteIconElevatedButton(
                            'label_share'.tr, () => {
                              controller.shareFile()
                        }, Icons.share))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
