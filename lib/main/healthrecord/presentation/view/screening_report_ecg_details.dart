// import 'package:cmed_user_app_flutter/main/healthrecord/presentation/controller/screening_report_ecg_details_controller.dart';
// import 'package:cmed_user_app_flutter/main/home/presentation/view/home_page.dart';
// import 'package:cmed_user_app_flutter/utils/color_util.dart';
// import 'package:cmed_user_app_flutter/utils/date_utils.dart';
// import 'package:cmed_user_app_flutter/utils/text_utils.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:marquee/marquee.dart';
//
// import '../../../../widget/cmed_header_with_back.dart';
// import '../../../../widget/cmed_white_elevated_icon_button.dart';
//
// class ScreeningReportECGDetails
//     extends GetView<ScreeningReportECGDetailsController> {
//   static String PATH = '/screening_report_ecg_details';
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               CMEDHeaderWithBack(
//                 'label_screening_report'.tr
//               ),
//               Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: Card(
//                       child: Padding(
//                         padding: const EdgeInsets.all(12),
//                         child: Row(
//                           children: [
//                             const Spacer(),
//                             const Icon(
//                               Icons.calendar_today_outlined,
//                               color: CMEDColor.primaryColor,
//                             ),
//                             Padding(
//                                 padding: const EdgeInsets.all(8),
//                                 child: Text(
//                                   "${'label_service_date'.tr}${CustomDateUtils.format(controller.screeningReport.value.measuredAt)}",
//                                   style: CMEDTextUtils.header1TextStyle,
//                                 )),
//                             const Spacer(),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
//                         child: Card(
//                           child: Padding(
//                             padding: const EdgeInsets.all(8),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Align(
//                                   alignment: Alignment.center,
//                                   child: Padding(
//                                       padding: const EdgeInsets.all(4),
//                                       child: Text(
//                                         controller.screeningReport.value.getMeasurementNameString(),
//                                         style: CMEDTextUtils.header1TextStyle,
//                                       )),
//                                 ),
//                                 const Divider(
//                                   height: 1,
//                                   color: CMEDColor.primaryColor,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Padding(
//                                       padding:
//                                           const EdgeInsets.fromLTRB(0, 8, 8, 8),
//                                       child: Container(
//                                           width: 136,
//                                           height: 136,
//                                           decoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(140),
//                                               border: Border.all(
//                                                   color: Color(controller
//                                                       .screeningReport.value
//                                                       .getColorCode()),
//                                                   width: 4.0,
//                                                   style: BorderStyle.solid)),
//                                           child: Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.center,
//                                             children: [
//                                               const Spacer(),
//                                               SvgPicture.asset(
//                                                   width: 40,
//                                                   height: 40,
//                                                   controller
//                                                       .screeningReport.value
//                                                       .getAssetPath()),
//                                               Padding(
//                                                 padding:
//                                                     const EdgeInsets.all(8),
//                                                 child: SizedBox(
//                                                   height: 20,
//                                                   child: Marquee(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .center,
//                                                     text:
//                                                         '${controller.screeningReport.value.getStatus()}',
//                                                     blankSpace: 20,
//                                                     pauseAfterRound:
//                                                         const Duration(
//                                                             seconds: 2),
//                                                   ),
//                                                 ),
//                                               ),
//                                               const Spacer(),
//                                             ],
//                                           )),
//                                     ),
//                                     Expanded(
//                                       child: Padding(
//                                           padding: const EdgeInsets.all(8),
//                                           child: Text(
//                                             controller.screeningReport.value
//                                                     .getAdvice() ??
//                                                 "",
//                                           )),
//                                     )
//                                   ],
//                                 ),
//                                 const SizedBox(
//                                   height: 16,
//                                 ),
//                                 Text(
//                                   '${'label_average_heart_rate'.tr}: ${controller.avgHeartRate} BPM',
//                                   style: CMEDTextUtils.inputTextLabelStyle,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: Container(),
//                                     ),
//                                     Padding(
//                                         padding: const EdgeInsets.only(
//                                             left: 4, top: 4, bottom: 4),
//                                         child: Text(
//                                           "55",
//                                           style:
//                                               CMEDTextUtils.extraSmallTextStyle,
//                                         )),
//                                     Expanded(
//                                       child: Container(),
//                                     ),
//                                     Padding(
//                                         padding: const EdgeInsets.symmetric(
//                                             vertical: 4),
//                                         child: Text(
//                                           "60",
//                                           style:
//                                               CMEDTextUtils.extraSmallTextStyle,
//                                         )),
//                                     Expanded(
//                                       child: Container(),
//                                     ),
//                                     Padding(
//                                         padding: const EdgeInsets.symmetric(
//                                             vertical: 4),
//                                         child: Text(
//                                           "100",
//                                           style:
//                                               CMEDTextUtils.extraSmallTextStyle,
//                                         )),
//                                     Expanded(
//                                       child: Container(),
//                                     ),
//                                   ],
//                                 ),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: Column(
//                                         children: [
//                                           Container(
//                                             height: 4,
//                                             decoration: BoxDecoration(
//                                                 color: controller
//                                                     .bradycardiaColor.value),
//                                           ),
//                                           Padding(
//                                               padding:
//                                                   const EdgeInsets.only(top: 4),
//                                               child: Text(
//                                                 'label_bradycardia'.tr,
//                                                 style: CMEDTextUtils
//                                                     .extraSmallTextStyle,
//                                               ))
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       width: 8,
//                                     ),
//                                     Expanded(
//                                       child: Column(
//                                         children: [
//                                           Container(
//                                             height: 4,
//                                             decoration: BoxDecoration(
//                                                 color: controller
//                                                     .roughlyNormalColor.value),
//                                           ),
//                                           Padding(
//                                               padding:
//                                                   const EdgeInsets.only(top: 4),
//                                               child: Text(
//                                                 'label_roughly_normal'.tr,
//                                                 style: CMEDTextUtils
//                                                     .extraSmallTextStyle,
//                                                 maxLines: 1,
//                                               ))
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       width: 8,
//                                     ),
//                                     Expanded(
//                                       child: Column(
//                                         children: [
//                                           Container(
//                                             height: 4,
//                                             decoration: BoxDecoration(
//                                                 color: controller
//                                                     .normalColor.value),
//                                           ),
//                                           Padding(
//                                               padding:
//                                                   const EdgeInsets.only(top: 4),
//                                               child: Text(
//                                                 'label_normal'.tr,
//                                                 style: CMEDTextUtils
//                                                     .extraSmallTextStyle,
//                                               ))
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       width: 8,
//                                     ),
//                                     Expanded(
//                                       child: Column(
//                                         children: [
//                                           Container(
//                                             height: 4,
//                                             decoration: BoxDecoration(
//                                                 color: controller
//                                                     .tachycardiaColor.value),
//                                           ),
//                                           Padding(
//                                               padding:
//                                                   const EdgeInsets.only(top: 4),
//                                               child: Text(
//                                                 'label_tachycardia'.tr,
//                                                 style: CMEDTextUtils
//                                                     .extraSmallTextStyle,
//                                                 maxLines: 1,
//                                               ))
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(
//                                   height: 24,
//                                 ),
//                                 Text(
//                                   '${'label_breathe_rate'.tr}: ${controller.breathRate}/m',
//                                   style: CMEDTextUtils.inputTextLabelStyle,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: Container(),
//                                     ),
//                                     Padding(
//                                         padding: const EdgeInsets.only(
//                                             left: 4, top: 4, bottom: 4),
//                                         child: Text(
//                                           "12",
//                                           style:
//                                               CMEDTextUtils.extraSmallTextStyle,
//                                         )),
//                                     Expanded(
//                                       child: Container(),
//                                     ),
//                                     Padding(
//                                         padding: const EdgeInsets.symmetric(
//                                             vertical: 4),
//                                         child: Text(
//                                           "24",
//                                           style:
//                                               CMEDTextUtils.extraSmallTextStyle,
//                                         )),
//                                     Expanded(
//                                       child: Container(),
//                                     ),
//                                   ],
//                                 ),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: Column(
//                                         children: [
//                                           Container(
//                                             height: 4,
//                                             decoration: BoxDecoration(
//                                                 color: controller
//                                                     .breathRateColorLow.value),
//                                           ),
//                                           Padding(
//                                               padding:
//                                                   const EdgeInsets.only(top: 4),
//                                               child: Text(
//                                                 'label_low'.tr,
//                                                 style: CMEDTextUtils
//                                                     .extraSmallTextStyle,
//                                               ))
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       width: 8,
//                                     ),
//                                     Expanded(
//                                       child: Column(
//                                         children: [
//                                           Container(
//                                             height: 4,
//                                             decoration: BoxDecoration(
//                                                 color: controller
//                                                     .breathRateColorNormal
//                                                     .value),
//                                           ),
//                                           Padding(
//                                               padding:
//                                                   const EdgeInsets.only(top: 4),
//                                               child: Text(
//                                                 'label_normal'.tr,
//                                                 style: CMEDTextUtils
//                                                     .extraSmallTextStyle,
//                                                 maxLines: 1,
//                                               ))
//                                         ],
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       width: 8,
//                                     ),
//                                     Expanded(
//                                       child: Column(
//                                         children: [
//                                           Container(
//                                             height: 4,
//                                             decoration: BoxDecoration(
//                                                 color: controller
//                                                     .breathRateColorHigh.value),
//                                           ),
//                                           Padding(
//                                               padding:
//                                                   const EdgeInsets.only(top: 4),
//                                               child: Text(
//                                                 'label_high'.tr,
//                                                 style: CMEDTextUtils
//                                                     .extraSmallTextStyle,
//                                               ))
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(
//                                   height: 24,
//                                 ),
//                                 Text(
//                                   '${'label_stress'.tr}: ${controller.pressure}/100',
//                                   style: CMEDTextUtils.inputTextLabelStyle,
//                                 ),
//                                 const SizedBox(
//                                   height: 8,
//                                 ),
//                                 Stack(
//                                   alignment: AlignmentDirectional.centerEnd,
//                                   children: [
//                                     Container(
//                                       height: 4,
//                                       decoration: BoxDecoration(
//                                           gradient: LinearGradient(
//                                         begin: Alignment.topLeft,
//                                         end: Alignment.bottomRight,
//                                         colors: [
//                                           Colors.lightBlue,
//                                           Colors.green.shade600,
//                                           Colors.red
//                                         ],
//                                       )),
//                                     ),
//                                     Row(
//                                       children: [
//                                         Spacer(
//                                           flex: controller.pressure.value,
//                                         ),
//                                         Expanded(
//                                           flex: 100 - controller.pressure.value,
//                                           child: Container(
//                                             height: 4,
//                                             decoration: BoxDecoration(
//                                                 color: Colors.grey.shade400),
//                                           ),
//                                         )
//                                       ],
//                                     )
//                                   ],
//                                 ),
//                                 const SizedBox(
//                                   height: 24,
//                                 ),
//                                 Text(
//                                   'label_further_analysis'.tr,
//                                   style: CMEDTextUtils.inputTextLabelStyle,
//                                 ),
//                                 const SizedBox(
//                                   height: 6,
//                                 ),
//                                 Text(
//                                   controller.suggestions.value,
//                                   style: CMEDTextUtils.labelTextStyle,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                       Obx(
//                         () => Visibility(
//                             visible: controller.isLoading.isTrue,
//                             child: const CircularProgressIndicator(color: CMEDColor.colorGreen,)),
//                       ),
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       Expanded(
//                           child: Padding(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 12.0),
//                               child: CMEDWhiteIconElevatedButton(
//                                   'label_download'.tr,
//                                   () => {controller.download()},
//                                   Icons.calendar_today_outlined))),
//                       Expanded(
//                           child: Padding(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 12.0),
//                               child: CMEDWhiteIconElevatedButton(
//                                   'label_share'.tr,
//                                   () => {controller.shareFile()},
//                                   Icons.share))),
//                     ],
//                   ),
//                   Row(
//                     children: [
//                       Expanded(
//                           child: Padding(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 12, vertical: 8),
//                               child: CMEDWhiteIconElevatedButton(
//                                   'label_go_to_home'.tr,
//                                   () => {
//                                         Get.offAllNamed(HomePage.PATH),
//                                       },
//                                   Icons.home))),
//                     ],
//                   ),
//                   const SizedBox(
//                     height: 16,
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
