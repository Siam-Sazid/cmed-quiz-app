import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
import '../controller/lab_report_details_controller.dart';

class LabReportDetails extends GetView<LabReportDetailsController>{
  static String PATH = '/lab_report_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            const Center(
              child: Text(
                "LabReport Details",
                style: TextStyle(color: Colors.black),
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(child: Padding(padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0), child: CMEDWhiteIconElevatedButton('label_download'.tr, () => {}, Icons.file_download_outlined))),

                Expanded(child: Padding(padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 6.0), child: CMEDWhiteIconElevatedButton('label_share'.tr, () => {}, Icons.share))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}