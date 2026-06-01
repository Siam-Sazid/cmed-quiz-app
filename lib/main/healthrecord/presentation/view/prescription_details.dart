// import 'dart:io';
//
// import 'package:cmed_user_app_flutter/widget/cmed_white_elevated_icon_button.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_pdfview/flutter_pdfview.dart';
// import 'package:get/get.dart';
//
// import '../../../../utils/color_util.dart';
// import '../../../../widget/cmed_header_with_back.dart';
// import '../../../../widget/no_data_available_without_expanded.dart';
// import '../controller/prescription_details_controller.dart';
//
// class PrescriptionDetails extends GetView<PrescriptionDetailsController> {
//   static String PATH = '/prescription_details';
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
//             Expanded(
//               child: Stack(alignment: Alignment.center, children: [
//                 Obx(
//                   () => Visibility(
//                       visible:  controller.isLoading.isFalse && controller.noDataAvailable.isFalse,
//                       child: PDFView(
//                         filePath: controller.filePath.value,
//                         enableSwipe: true,
//                         autoSpacing: false,
//                         pageFling: true,
//                         onRender: (_pages) {
//                           debugPrint("_pages:$_pages");
//                         },
//                         onError: (error) {
//                           debugPrint(error.toString());
//                         },
//                         onPageError: (page, error) {
//                           debugPrint('$page: ${error.toString()}');
//                         },
//                         onViewCreated: (PDFViewController pdfViewController) {
//                           debugPrint("pdfViewController:$pdfViewController");
//                         },
//                       )),
//                 ),
//                 Obx(
//                   () => Visibility(visible: controller.isLoading.value, child: const CircularProgressIndicator(color: CMEDColor.colorGreen,)),
//                 ),
//                 Obx(() => Visibility(visible: controller.noDataAvailable.value, child: NoDataViewWithoutExpanded(),)),
//
//               ]),
//             ),
//             Row(
//               children: [
//                 Expanded(
//                     child: Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
//                         child: CMEDWhiteIconElevatedButton('label_download'.tr, () {
//                           controller.download();
//                         }, Icons.file_download_outlined))),
//                 Expanded(
//                     child: Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 12.0), child: CMEDWhiteIconElevatedButton('label_share'.tr, () => {controller.shareFile()}, Icons.share))),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
