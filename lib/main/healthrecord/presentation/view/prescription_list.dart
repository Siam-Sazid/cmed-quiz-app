import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/prescription_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/prescription_list_controller.dart';
import 'item_prescription.dart';

class PrescriptionList extends GetView<PrescriptionListController> {
  static String PATH = '/prescription_list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Obx(
          () => ListView.builder(
            itemCount: controller.prescriptionList.length,
            itemBuilder: (BuildContext context, int index) {
              return ItemPrescription(
                controller.prescriptionList[index],
                onClickAction: () => {
                  Get.toNamed(PrescriptionDetails.PATH, arguments: [
                    {"prescriptionId": controller.prescriptionList[index].id}
                  ])
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
