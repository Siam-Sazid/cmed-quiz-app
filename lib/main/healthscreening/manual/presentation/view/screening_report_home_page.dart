// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../../../utils/color_util.dart';
// import '../../../../../widget/ads/cmed_available_doctor_ads.dart';
// import '../../../../../widget/cmed_header_with_back.dart';
// import '../controller/screening_report_home_controller.dart';
// import 'item_screening_record_home.dart';
// import 'measurement_selected_options_device_page.dart';
// import 'measurement_selected_options_page.dart';
//
// class ScreeningReportHomePage extends GetView<ScreeningReportHomeController> {
//   static String PATH = '/screening_report_home_page';
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             CMEDHeaderWithBack(
//               'label_health_screening'.tr,
//             ),
//             const SizedBox(
//               height: 12,
//             ),
//             ItemScreeringRecordHome(
//               'label_measure_health_vitals'.tr,
//               "assets/images/measurement/measure_health_vitals.svg",
//               subTitle: 'label_automatically_measure_your_health_data'.tr,
//               onClickAction: () => {
//                 // debugPrint("ItemHealthRecordHome click"),
//                 Get.toNamed(MeasurementSelectedOptionsDevicePage.PATH),
//               },
//             ),
//             ItemScreeringRecordHome(
//               'label_store_health_record'.tr,
//               "assets/images/measurement/store_health_records.svg",
//               subTitle: 'label_manually_enter_your_health_data'.tr,
//               onClickAction: () => {
//                 // debugPrint("ItemHealthRecordHome click"),
//                 Get.toNamed(MeasurementSelectedOptionsPage.PATH),
//               },
//             ),
//             const SizedBox(
//               height: 16,
//             ),
//             Obx(() => Visibility(
//               visible: controller.doctorInfoList.isNotEmpty,
//               child: Row(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(left: 16.0),
//                     child: Text('label_doctor_in_our_platform'.tr,
//                         style: const TextStyle(
//                           fontSize: 14.0,
//                           color: CMEDColor.blackColor,
//                           fontWeight: FontWeight.w600,
//                         )),
//                   ),
//                 ],
//               ),
//             ),),
//             const SizedBox(
//               height: 0.0,
//             ),
//
//            Obx(() =>  Visibility(
//               visible: controller.doctorInfoList.isNotEmpty,
//               child: SizedBox(
//                 height: 268.0,
//                 child: Obx(
//                       () => Padding(
//                     padding: const EdgeInsets.all(4.0),
//                     child: ListView.builder(
//                       scrollDirection: Axis.horizontal,
//                       itemCount: controller.doctorInfoList.length,
//                       itemBuilder:
//                           (BuildContext context, int index) {
//                         return AvailableDoctorAds(
//                           controller.doctorInfoList[index],
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//            ),
//           ],
//         ),
//       ),
//     );
//   }
// }
