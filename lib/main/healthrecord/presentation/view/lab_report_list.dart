import 'package:cmed_user_app_flutter/main/healthrecord/presentation/controller/lab_report_list_controller.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/lab_report_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../widget/cmed_filtering_and_sort_options.dart';
import '../../../../widget/cmed_from_to_date_picker.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import 'item_lab_report.dart';

class LabReportList extends GetView<LabReportListController> {
  static String PATH = '/lab_report_list';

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
              padding:
              const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
              child: CMEDFromToDatePicker(
                onClickFromDate: () => {
                  debugPrint("onClickFromDate click"),
                },
                onClickToDate: () => {
                  debugPrint("onClickToDate click"),
                },
              ),
            ),
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2),
              child: CMEDFilteringAndSortOption(
                SizedBox(width: MediaQuery.of(context).size.width,
                  height: 240,
                  child: const Card(child: Text('Lab Report filtering'),),),
                onClickSortButton: () => {
                  debugPrint("onClickSortButton click"),
                },
                onClickFilterButton: () => {
                  debugPrint("onClickFilterButton click"),
                },
              ),
            ),
            Obx(
              () => Expanded(
                child: ListView.builder(
                  itemCount: controller.labReportList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ItemLabReport(
                      controller.labReportList[index],
                      onClickAction: () => {
                        Get.toNamed(LabReportDetails.PATH, arguments: [
                          {"prescriptionId": controller.labReportList[index].id}
                        ])
                      },
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteIconElevatedButton('label_upload'.tr,
                        () => {}, Icons.file_upload_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
