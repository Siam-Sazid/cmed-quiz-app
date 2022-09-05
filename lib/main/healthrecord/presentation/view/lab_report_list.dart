import 'package:cmed_user_app_flutter/main/healthrecord/presentation/controller/lab_report_list_controller.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/lab_report_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../widget/bottomsheet/lab_test_list_bottom_sheet.dart';
import '../../../../widget/cmed_filtering_and_sort_options.dart';
import '../../../../widget/cmed_from_to_date_picker.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../../widget/no_data_available.dart';
import '../../domain/dto/lab_report_dto.dart';
import '../../domain/dto/lab_test_dto.dart';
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
                selectFromDate: controller.fromDate,
                selectToDate: controller.toDate,
                onSelectFromDate: (data) {
                  DateTime date = data;
                  debugPrint("data: ${(date)}");
                  controller.fromDate = data;
                  controller.getLabReports(
                      fromDate: date.millisecondsSinceEpoch,
                      toDate: controller.toDate.millisecondsSinceEpoch);
                },
                onSelectToDate: (data) {
                  DateTime date = data;
                  debugPrint("data: ${(date)}");
                  controller.toDate = data;
                  controller.getLabReports(
                      fromDate: controller.fromDate.millisecondsSinceEpoch,
                      toDate: date.millisecondsSinceEpoch);
                },
              ),
            ),
            Visibility(
              visible: false,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2),
                child: CMEDFilteringAndSortOption(
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 420,
                    child: LabTestListBottomSheet(
                      labTestList: [
                        LabTestDTO(0, 'CBC', 1234, 'uuid'),
                        LabTestDTO(1, 'Urine RME', 1235, 'uuid'),
                      ],
                    ),
                  ),
                  onClickSortButton: () => {
                    debugPrint("onClickSortButton click"),
                  },
                  onClickFilterButton: () => {
                    debugPrint("onClickFilterButton click"),
                  },
                ),
              ),
            ),
            Obx(
              () => Visibility(
                visible: controller.isLoading.value ||
                    controller.labReportList.isNotEmpty,
                child: Expanded(
                  child: Stack(
                    children: [
                      ListView.builder(
                        itemCount: controller.labReportList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return ItemLabReport(
                            controller.labReportList[index],
                            onClickAction: () => {
                              Get.toNamed(LabReportDetails.PATH, arguments: [
                                {LAB_REPORT: controller.labReportList[index]}
                              ])
                            },
                          );
                        },
                      ),
                      Visibility(
                          visible: controller.isLoading.value,
                          child:
                              const Center(child: CircularProgressIndicator())),
                    ],
                  ),
                ),
              ),
            ),
            Obx(() => Visibility(
                visible: !controller.isLoading.value &&
                    controller.labReportList.isEmpty,
                child: const SizedBox(
                  height: 8.0,
                ))),
            Obx(() => Visibility(
                visible: !controller.isLoading.value &&
                    controller.labReportList.isEmpty,
                child: NoDataView(
                  message: 'message_no_lab_report'.tr,
                ))),
               Padding(
                 padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                 child: Row(
                   children: [
                     Expanded(
                       child: CMEDWhiteIconElevatedButton('label_upload'.tr,
                               () => {
                             debugPrint("onClickFilterButton click"),
                             showPictureUpload((onItemSelect){
                               controller.labReportDTO;
                             })
                           }, Icons.file_upload_outlined),
                     ),
                   ],
                 ),
               ),
          ],
        ),
      ),
    );
  }

  void showPictureUpload(Function onItemSelect) {
    CMEDBottomSheetNavigator.openLabReportSheet(controller.labReportDTO);
  }
}
