// import 'package:cmed_user_app_flutter/api/api_constant.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/screening_report_ecg_details.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../../utils/color_util.dart';
// import '../../../../utils/date_utils.dart';
// import '../../../../widget/bottomsheet/cmed_screening_report_filter_bottom_sheet.dart';
// import '../../../../widget/cmed_filtering_and_sort_options.dart';
// import '../../../../widget/cmed_from_to_date_picker.dart';
// import '../../../../widget/cmed_header_with_back.dart';
// import '../../../../widget/cmed_white_elevated_icon_button.dart';
// import '../../../../widget/no_data_available.dart';
// import '../../../masterdata/domain/dto/master_data_dto.dart';
// import '../controller/screening_reoprt_list_controller.dart';
// import 'item_screening_report.dart';
// import 'screening_report_details.dart';
//
// class ScreeningReportList extends GetView<ScreeningReportListController> {
//   static String PATH = '/screeningReport_list';
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             CMEDHeaderWithBack(
//               'label_screening_report'.tr
//             ),
//             const SizedBox(
//               height: 8,
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
//               child: Obx(() => CMEDFromToDatePicker(
//                 selectFromDate: controller.fromDate,
//                 selectToDate: controller.toDate.value,
//                 onSelectFromDate: (data) {
//                   DateTime date = data;
//                   debugPrint("data: ${(date)}");
//                   controller.fromDate = data;
//                   controller.pageNo = 0;
//                   controller.screeningReportList.clear();
//                   controller.toDate.value =
//                       CustomDateUtils.getLastTime(controller.toDate.value);
//                   controller.fromDate = CustomDateUtils.getFirstTime(date);
//                   controller.getScreeningReports();
//                 },
//                 onSelectToDate: (data) {
//                   DateTime date = data;
//                   debugPrint("data: ${(date)}");
//                   controller.toDate.value = data;
//                   controller.pageNo = 0;
//                   controller.screeningReportList.clear();
//                   controller.toDate.value = CustomDateUtils.getLastTime(date);
//                   controller.fromDate = CustomDateUtils.getFirstTime(controller.fromDate);
//                   controller.getScreeningReports();
//                 },
//               )),
//             ),
//             Obx(
//               () => Visibility(
//                 visible: controller.screeningTypeList.isNotEmpty,
//                 child: Padding(
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2),
//                   child: CMEDFilteringAndSortOption(
//                     CMEDScreeningReportFilterBottomSheets(
//                       () {
//                         controller.getScreeningReports();
//                       },
//                       controller.screeningTypeList,
//                     ),
//                     onClickSortButton: (MasterDataDTO data) => {
//                       debugPrint("onClickSortButton click: ${data.type}"),
//                       controller.sortItemIndex.value = data.index ?? 0,
//                       controller.order.value =
//                           OrderEnum.getOrder(data.value).name,
//                       controller.getScreeningReports()
//                     },
//                     selectedItemPosition: controller.sortItemIndex.value,
//                   ),
//                 ),
//               ),
//             ),
//             Obx(
//               () => Visibility(
//                 visible: controller.isLoading.value ||
//                     controller.screeningReportList.isNotEmpty,
//                 child: Expanded(
//                   child: Stack(
//                     children: [
//                       Obx(() {
//                         return ListView.builder(
//                           itemCount: controller.screeningReportList.length,
//                           controller: controller.scrollController,
//                           itemBuilder: (BuildContext context, int index) {
//                             return ItemScreeningReport(
//                               controller.screeningReportList[index],
//                               onClickAction: () => {
//                                 if(controller.screeningReportList[index].measurementTypeCodeId == MeasurementType.ECG.value) {
//                                   Get.toNamed(ScreeningReportECGDetails.PATH,
//                                       arguments: [
//                                         {
//                                           "screeningReport": controller
//                                               .screeningReportList[index]
//                                         }
//                                       ])
//                                 } else {
//                                   Get.toNamed(ScreeningReportDetails.PATH,
//                                       arguments: [
//                                         {
//                                           "screeningReport": controller
//                                               .screeningReportList[index]
//                                         }
//                                       ])
//                                 }
//                               },
//                             );
//                           },
//                         );
//                       }),
//                       Visibility(
//                           visible: controller.isLoading.value,
//                           child:
//                               const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,))),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             Obx(() => Visibility(
//                 visible: !controller.isLoading.value &&
//                     controller.screeningReportList.isEmpty,
//                 child: const SizedBox(
//                   height: 8.0,
//                 ))),
//             Obx(() => Visibility(
//                 visible: !controller.isLoading.value &&
//                     controller.screeningReportList.isEmpty,
//                 child: NoDataView(
//                   message: 'message_no_measurement'.tr,
//                 ))),
//             Row(
//               children: [
//                 Expanded(
//                     child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 12.0, horizontal: 12.0),
//                         child: CMEDWhiteIconElevatedButton(
//                             'label_download'.tr,
//                             () => {controller.download()},
//                             Icons.file_download_outlined))),
//                 Expanded(
//                     child: Padding(
//                   padding: const EdgeInsets.symmetric(
//                       vertical: 4.0, horizontal: 12.0),
//                   child: CMEDWhiteIconElevatedButton('label_share'.tr,
//                       () => {controller.shareFile()}, Icons.share),
//                 )),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
