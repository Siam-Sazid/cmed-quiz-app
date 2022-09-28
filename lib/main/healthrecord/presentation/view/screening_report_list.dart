import 'package:cmed_user_app_flutter/main/healthscreening/domain/dto/screening_report_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/date_utils.dart';
import '../../../../widget/bottomsheet/cmed_screening_report_filter_bottom_sheet.dart';
import '../../../../widget/cmed_filtering_and_sort_options.dart';
import '../../../../widget/cmed_from_to_date_picker.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../../widget/no_data_available.dart';
import '../controller/screening_reoprt_list_controller.dart';
import 'item_screening_report.dart';
import 'screening_report_details.dart';

class ScreeningReportList extends GetView<ScreeningReportListController> {
  static String PATH = '/screeningReport_list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_screening_report'.tr,
              onClickAction: () => {
                debugPrint("Screening Report"),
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
                  controller.pageNo = 0;
                  controller.screeningReportList.clear();
                  controller.getScreeningReports(
                      fromDate: CustomDateUtils.getFirstTime(date)
                          .millisecondsSinceEpoch,
                      toDate: CustomDateUtils.getLastTime(controller.toDate)
                          .millisecondsSinceEpoch);
                },
                onSelectToDate: (data) {
                  DateTime date = data;
                  debugPrint("data: ${(date)}");
                  controller.toDate = data;
                  controller.pageNo = 0;
                  controller.screeningReportList.clear();
                  controller.getScreeningReports(
                      fromDate: CustomDateUtils.getFirstTime(controller.fromDate)
                          .millisecondsSinceEpoch,
                      toDate: CustomDateUtils.getLastTime(date)
                          .millisecondsSinceEpoch);
                },
              ),
            ),
           Obx(() => Visibility(
              visible: controller.screeningTypeList.isNotEmpty,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2),
                child: CMEDFilteringAndSortOption(
                    CMEDScreeningReportFilterBottomSheets((){
                      for(ScreeningTypeDTO s in controller.screeningTypeList){
                        debugPrint("code: ${s.name} isSelected: ${s.isSelected}");
                      }
                    },controller.screeningTypeList),
                  onClickSortButton: () => {
                    debugPrint("onClickSortButton click"),
                  },

                ),
              ),
            ),),
            Obx(
              () => Visibility(
                visible: controller.isLoading.value ||
                    controller.screeningReportList.isNotEmpty,
                child: Expanded(
                  child: Stack(
                    children: [
                      Obx(() {
                        return ListView.builder(
                          itemCount: controller.screeningReportList.length,
                          controller: controller.scrollController,
                          itemBuilder: (BuildContext context, int index) {
                            return ItemScreeningReport(
                              controller.screeningReportList[index],
                              onClickAction: () => {
                                Get.toNamed(ScreeningReportDetails.PATH,
                                    arguments: [
                                      {
                                        "screeningReport": controller
                                            .screeningReportList[index]
                                      }
                                    ])
                              },
                            );
                          },
                        );
                      }),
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
                    controller.screeningReportList.isEmpty,
                child: const SizedBox(
                  height: 8.0,
                ))),
            Obx(() => Visibility(
                visible: !controller.isLoading.value &&
                    controller.screeningReportList.isEmpty,
                child: NoDataView(
                  message: 'message_no_measurement'.tr,
                ))),
            Row(
              children: [
                Expanded(
                    child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12.0, horizontal: 12.0),
                        child: CMEDWhiteIconElevatedButton(
                            'label_download'.tr,
                            () => {controller.download()},
                            Icons.calendar_today_outlined))),
                Expanded(
                    child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 4.0, horizontal: 12.0),
                  child: CMEDWhiteIconElevatedButton('label_share'.tr,
                      () => {controller.shareFile()}, Icons.share),
                )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
