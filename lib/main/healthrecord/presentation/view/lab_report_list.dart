import 'package:cmed_user_app_flutter/main/healthrecord/presentation/controller/lab_report_list_controller.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/lab_report_details.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../../../../api/api_constant.dart';
import '../../../../utils/color_util.dart';
import '../../../../utils/date_utils.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../widget/bottomsheet/lab_test_list_bottom_sheet.dart';
import '../../../../widget/cmed_filtering_and_sort_options.dart';
import '../../../../widget/cmed_from_to_date_picker.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../../widget/no_data_available.dart';
import '../../../fileloader/domain/lab_report_prescriptionn_upload_request_dto.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../domain/dto/lab_report_dto.dart';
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
                  controller.pageNo = 0;
                  controller.labReportList.clear();
                  controller.getLabReports(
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
                  controller.labReportList.clear();
                  controller.getLabReports(
                      fromDate:
                          CustomDateUtils.getFirstTime(controller.fromDate)
                              .millisecondsSinceEpoch,
                      toDate: CustomDateUtils.getLastTime(date)
                          .millisecondsSinceEpoch);
                },
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2),
              child: Obx(() => CMEDFilteringAndSortOption(
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 440,
                      child: LabTestListBottomSheet(
                        labTestList: controller.labTestList,
                        doneAction: () {
                          debugPrint("onClickDoneButton");
                          controller.applyFilter();
                        },
                      ),
                    ),
                    onClickSortButton: (MasterDataDTO data) => {
                      debugPrint("onClickSortButton click"),
                      controller.sortItemIndex.value = data.index ?? 0,
                      controller.sort.value =
                          OrderEnum.getOrder(data.value).name,
                      controller.getLabReports(
                          fromDate: CustomDateUtils.getFirstTime(controller.fromDate).millisecondsSinceEpoch,
                          toDate: CustomDateUtils.getLastTime(controller.toDate).millisecondsSinceEpoch)
                    },
                    selectedItemPosition: controller.sortItemIndex.value,
                  )),
            ),
            Obx(
              () => Visibility(
                visible: controller.isLoading.value ||
                    controller.filteredLabReportList.isNotEmpty,
                child: Expanded(
                  child: Stack(
                    children: [
                      ListView.builder(
                        itemCount: controller.filteredLabReportList.length,
                        controller: controller.scrollController,
                        itemBuilder: (BuildContext context, int index) {
                          return ItemLabReport(
                            controller.filteredLabReportList[index],
                            onClickAction: () => {
                              Get.toNamed(LabReportDetails.PATH, arguments: [
                                {
                                  LAB_REPORT:
                                      controller.filteredLabReportList[index]
                                }
                              ])
                            },
                          );
                        },
                      ),
                      Visibility(
                          visible: controller.isLoading.value,
                          child:
                              const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,))),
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
            Obx(() => Visibility(
                  visible: controller.isUploading.value,
                  child: Row(
                    children: [
                      const SizedBox(
                        width: 4,
                      ),
                      Expanded(
                        child: LinearPercentIndicator(
                          lineHeight: 5.0,
                          leading: Text(
                            'label_uploading'.tr,
                            style: CMEDTextUtils.labelTextStyle,
                          ),
                          trailing: Text(
                            "${controller.uploadingPercent.value.toInt().toString()}%",
                            style: CMEDTextUtils.labelTextStyle,
                          ),
                          percent: (controller.uploadingPercent.value
                                      .toPrecision(2) /
                                  100)
                              .toPrecision(1),
                          barRadius: const Radius.circular(8.0),
                          backgroundColor: CMEDColor.selectedItemColor,
                          progressColor: CMEDColor.primaryColor,
                        ),
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                    ],
                  ),
                )),
            Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteIconElevatedButton('label_upload'.tr, () {
                      if (controller.isUploading.value) {
                        CMEDToastUtils.showErrorToast(
                            'Already uploading. Please wait..');
                        return;
                      }
                      CMEDBottomSheetNavigator.openLabReportUploadSheet(
                          (LabReportPrescriptionUploadRequestDTO formData) {
                        controller.uploadFile(formData);
                      });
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
}
