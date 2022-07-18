import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_primary_elevated_button.dart';
import '../controller/prescription_details_controller.dart';

class PrescriptionDetails extends GetView<PrescriptionDetailsController> {
  static String PATH = '/prescription_details';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: CMEDColor.backgroundColor,
          margin: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Container(
                child: Center(
                  child: Obx(
                    () => Text(
                      "Prescription Details: ${controller.prescriptionId}",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.all(10),
                child: Row(
                  children: [
                    Spacer(),
                    CMEDPrimaryElevatedButton(
                      'Download',
                      () => {
                        debugPrint("Download Button click"),
                      },
                      width: 140,
                    ),
                    Spacer(),
                    CMEDPrimaryElevatedButton(
                      'Share',
                      () => {
                        debugPrint("Share Button click"),
                      },
                      width: 140,
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
