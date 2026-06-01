// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_and%20_lab_report_base_dto.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/lab_report_details.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/prescription_details.dart';
// import 'package:cmed_user_app_flutter/widget/bottomsheet/bottom_sheet_navigator.dart';
// import 'package:cmed_user_app_flutter/widget/bottomsheet/doctor_list_bottom_sheet.dart';
// import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_icon_button.dart';
// import 'package:cmed_user_app_flutter/widget/no_data_available.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:percent_indicator/linear_percent_indicator.dart';
//
// import '../../../../api/api_constant.dart';
// import '../../../../utils/color_util.dart';
// import '../../../../utils/date_utils.dart';
// import '../../../../utils/text_utils.dart';
// import '../../../../widget/cmed_filtering_and_sort_options.dart';
// import '../../../../widget/cmed_from_to_date_picker.dart';
// import '../../../../widget/cmed_header_with_back.dart';
// import '../../../fileloader/domain/lab_report_prescriptionn_upload_request_dto.dart';
// import '../../../masterdata/domain/dto/master_data_dto.dart';
// import '../../domain/dto/prescription_dto.dart';
// import '../controller/prescription_list_controller.dart';
// import 'item_prescription.dart';
//
// class PrescriptionList extends GetView<PrescriptionListController> {
//   static String PATH = '/prescription_list';
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             CMEDHeaderWithBack(
//               'label_prescription'.tr
//             ),
//             const SizedBox(
//               height: 8,
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
//               child: CMEDFromToDatePicker(
//                 selectFromDate: controller.fromDate,
//                 selectToDate: controller.toDate,
//                 onSelectFromDate: (data) {
//                   DateTime date = data;
//                   debugPrint("data: ${(date)}");
//                   controller.fromDate = data;
//                   controller.pageNo = 0;
//                   controller.prescriptionList.clear();
//                   controller.getPrescriptions(
//                       fromDate: CustomDateUtils.getFirstTime(date)
//                           .millisecondsSinceEpoch,
//                       toDate: CustomDateUtils.getLastTime(controller.toDate)
//                           .millisecondsSinceEpoch);
//                 },
//                 onSelectToDate: (data) {
//                   DateTime date = data;
//                   debugPrint("data: ${(date)}");
//                   controller.toDate = data;
//                   controller.pageNo = 0;
//                   controller.prescriptionList.clear();
//                   controller.getPrescriptions(
//                       fromDate:
//                           CustomDateUtils.getFirstTime(controller.fromDate)
//                               .millisecondsSinceEpoch,
//                       toDate: CustomDateUtils.getLastTime(date)
//                           .millisecondsSinceEpoch);
//                 },
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets.symmetric(horizontal: 12.0, vertical: 2),
//               child: Obx(() => CMEDFilteringAndSortOption(
//                     SizedBox(
//                       width: MediaQuery.of(context).size.width,
//                       height: 440,
//                       child: DoctorListBottomSheet(
//                         doctorList: controller.doctorList,
//                         doneAction: () {
//                           debugPrint("onClickDoneButton");
//                           controller.applyFilter();
//                         },
//                       ),
//                     ),
//                     onClickSortButton: (MasterDataDTO data) => {
//                       debugPrint("onClickSortButton click: ${data.type}"),
//                       controller.sortItemIndex.value = data.index ?? 0,
//                       controller.sort.value =
//                           OrderEnum.getOrder(data.value).name,
//                       controller.getPrescriptions(
//                           fromDate:
//                               CustomDateUtils.getFirstTime(controller.fromDate)
//                                   .millisecondsSinceEpoch,
//                           toDate: CustomDateUtils.getLastTime(controller.toDate)
//                               .millisecondsSinceEpoch)
//                     },
//                     selectedItemPosition: controller.sortItemIndex.value,
//                   )),
//             ),
//             Obx(
//               () => Visibility(
//                 visible: controller.isLoading.value ||
//                     controller.filteredPrescriptionList.isNotEmpty,
//                 child: Expanded(
//                   child: Stack(
//                     children: [
//                       ListView.builder(
//                         itemCount: controller.filteredPrescriptionList.length,
//                         controller: controller.scrollController,
//                         itemBuilder: (BuildContext context, int index) {
//                           return ItemPrescription(
//                             controller.filteredPrescriptionList[index],
//                             onClickAction: () => {
//                               controller.filteredPrescriptionList[index]
//                                           .getItemType() ==
//                                       PrescriptionAndLabReportBaseDto
//                                           .VIEW_TYPE_PRESCRIPTION
//                                   ? Get.toNamed(PrescriptionDetails.PATH,
//                                       arguments: [
//                                           {
//                                             PRESCRIPTION: controller
//                                                     .filteredPrescriptionList[
//                                                 index] as PrescriptionDTO
//                                           }
//                                         ])
//                                   : Get.toNamed(LabReportDetails.PATH,
//                                       arguments: [
//                                           {
//                                             LAB_REPORT: controller
//                                                 .filteredPrescriptionList[index]
//                                           }
//                                         ])
//                             },
//                           );
//                         },
//                       ),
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
//                     controller.prescriptionList.isEmpty,
//                 child: const SizedBox(
//                   height: 8.0,
//                 ))),
//             Obx(() => Visibility(
//                 visible: !controller.isLoading.value &&
//                     controller.prescriptionList.isEmpty,
//                 child: NoDataView(
//                   message: 'message_no_prescription'.tr,
//                 ))),
//             Obx(() => Visibility(
//                   visible: controller.isUploading.value,
//                   child: Row(
//                     children: [
//                       const SizedBox(
//                         width: 4,
//                       ),
//                       Expanded(
//                         child: LinearPercentIndicator(
//                           lineHeight: 5.0,
//                           leading: Text(
//                             'label_uploading'.tr,
//                             style: CMEDTextUtils.labelTextStyle,
//                           ),
//                           trailing: Text(
//                             "${controller.uploadingPercent.value.toInt().toString()}%",
//                             style: CMEDTextUtils.labelTextStyle,
//                           ),
//                           percent: (controller.uploadingPercent.value
//                                       .toPrecision(2) /
//                                   100)
//                               .toPrecision(1),
//                           barRadius: const Radius.circular(8.0),
//                           backgroundColor: CMEDColor.selectedItemColor,
//                           progressColor: CMEDColor.primaryColor,
//                         ),
//                       ),
//                       const SizedBox(
//                         width: 4,
//                       ),
//                     ],
//                   ),
//                 )),
//             Visibility(
//               visible: true,
//               child: Padding(
//                 padding:
//                     const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: CMEDWhiteIconElevatedButton('label_upload'.tr, () {
//                         CMEDBottomSheetNavigator.openPrescriptionUploadSheet(
//                             (LabReportPrescriptionUploadRequestDTO data) {
//                           controller.uploadFile(data);
//                         }, controller.doctorList);
//                       }, Icons.file_upload_outlined),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
