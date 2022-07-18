import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/prescription_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../controller/prescription_list_controller.dart';
import 'item_prescription.dart';

class PrescriptionList extends GetView<PrescriptionListController> {
  static String PATH = '/prescription_list';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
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
            Obx(
              () => Expanded(
                child: ListView.builder(
                  itemCount: controller.prescriptionList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ItemPrescription(
                      controller.prescriptionList[index],
                      onClickAction: () => {
                        Get.toNamed(PrescriptionDetails.PATH, arguments: [
                          {
                            "prescriptionId":
                                controller.prescriptionList[index].id
                          }
                        ])
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
