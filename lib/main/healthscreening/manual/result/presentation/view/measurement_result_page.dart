// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:get/get_state_manager/src/simple/get_view.dart';
//
// import '../../../../../../utils/color_util.dart';
// import '../../../../../../widget/cmed_header_with_back_without_username.dart';
// import '../../../../../../widget/cmed_white_elevated_button.dart';
// import '../controller/measurement_result_controller.dart';
//
// class MeasurementResultPage extends GetView<MeasurementResultController> {
//   static String PATH = '/measurement_result_page';
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             CMEDHeaderWithBackWithOutUserName(
//               "Body Temperature",
//               onClickAction: () => {
//                 debugPrint("Family member  from  Blood Pressure"),
//               },
//             ),
//             const SizedBox(
//               height: 12,
//             ),
//             Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: Card(
//                 shadowColor: CMEDColor.primaryColor,
//                 elevation: 2,
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     children: <Widget>[
//                       const SizedBox(
//                         height: 4,
//                       ),
//                       Center(
//                         child: Text('input_label_temp'.tr,
//                             textAlign: TextAlign.center,
//                             style: const TextStyle(
//                                 color: CMEDColor.blackColor,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.bold)),
//                       ),
//                       SvgPicture.asset(
//                         width: 42,
//                         height: 20,
//                         "assets/images/measurement/underline.svg",
//                       ),
//                       const SizedBox(
//                         height: 8,
//                       ),
//                       Container(
//                         color: CMEDColor.accentBackgroundColor,
//                         height: 48,
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             const SizedBox(
//                               width: 2,
//                             ),
//                             const Expanded(
//                                 flex: 7,
//                                 child: Padding(
//                                   padding: EdgeInsets.all(8.0),
//                                   child: Text("Remeasure Body Mass Index",
//                                       style: TextStyle(
//                                         color: CMEDColor.blackColor,
//                                         fontSize: 14,
//                                         // fontFamily: 'Poppins'
//                                       )),
//                                 )),
//                             const SizedBox(
//                               width: 8,
//                             ),
//                             Expanded(
//                               flex: 1,
//                               child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: SvgPicture.asset(
//                                   width: 24,
//                                   "assets/images/measurement/circle.svg",
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 8,
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.fromLTRB(0,8.0,0,0),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             const SizedBox(
//                               width: 2,
//                             ),
//                             Container(
//                               width: 115.0,
//                               height: 115.0,
//                               decoration: BoxDecoration(
//                                 border: Border.all(width: 4, color: Colors.yellowAccent),
//                                 shape: BoxShape.circle,
//                               ),
//
//                               child: Column(
//                                 children: [
//                                   const SizedBox(
//                                     height: 12,
//                                   ),
//                                   SvgPicture.asset(
//                                     width: 56,
//                                     "assets/images/measurement/bmi.svg",
//                                     alignment: Alignment.center,
//                                   ),
//                                   const SizedBox(
//                                     height: 4,
//                                   ),
//                                   const Text("Normal",
//                                       style: TextStyle(
//                                           color: CMEDColor.blackColor,
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold)),
//                                 ],
//                               ),
//                             ),
//
//                             const Expanded(
//                               flex: 1,
//                               child: Padding(
//                                 padding: EdgeInsets.fromLTRB(16.0,0.0,0.0,0.0),
//                                 child: Text(
//                                     "Normal blood pressure. Please maintain this pressure by regular physical activity and balanced diet.",
//                                     style: TextStyle(
//                                         color: CMEDColor.blackColor,
//                                         fontSize: 14,
//                                       )),
//
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 8,
//                       ),
//                       SvgPicture.asset(
//                         width: 42,
//                         height: 20,
//                         "assets/images/measurement/underline.svg",
//                       ),
//                       const SizedBox(
//                         height: 8,
//                       ),
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           const SizedBox(
//                             width: 2,
//                           ),
//                           Expanded(
//                               flex: 1,
//                               child: Column(
//                                 children: const [
//                                   Text("Height",
//                                       style: TextStyle(
//                                           color: CMEDColor.blackColor,
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.bold)),
//                                   SizedBox(
//                                     height: 8,
//                                   ),
//                                   Text("114.5",
//                                       style: TextStyle(
//                                           color: CMEDColor.primaryColor,
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.bold)),
//                                   SizedBox(
//                                     height: 8,
//                                   ),
//                                   Text("Centimeter",
//                                       style: TextStyle(
//                                         color: CMEDColor.blackColor,
//                                         fontSize: 14,
//                                       )),
//                                 ],
//                               )),
//                           const SizedBox(
//                             width: 8,
//                           ),
//                           Expanded(
//                               flex: 1,
//                               child: Column(
//                                 children: const [
//                                   Text("B.M.I",
//                                       style: TextStyle(
//                                           color: CMEDColor.blackColor,
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.bold)),
//                                   SizedBox(
//                                     height: 8,
//                                   ),
//                                   Text("22.4",
//                                       style: TextStyle(
//                                           color: CMEDColor.primaryColor,
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.bold)),
//                                   SizedBox(
//                                     height: 8,
//                                   ),
//                                   Text("Ratio",
//                                       style: TextStyle(
//                                         color: CMEDColor.blackColor,
//                                         fontSize: 14,
//                                       )),
//                                 ],
//                               )),
//                           const SizedBox(
//                             width: 8,
//                           ),
//                           Expanded(
//                               flex: 1,
//                               child: Column(
//                                 children: const [
//                                   Text("Weight",
//                                       style: TextStyle(
//                                           color: CMEDColor.blackColor,
//                                           fontSize: 14,
//                                           fontWeight: FontWeight.bold)),
//                                   SizedBox(
//                                     height: 8,
//                                   ),
//                                   Text("114.5",
//                                       style: TextStyle(
//                                           color: CMEDColor.primaryColor,
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.bold)),
//                                   SizedBox(
//                                     height: 8,
//                                   ),
//                                   Text("llbs",
//                                       style: TextStyle(
//                                         color: CMEDColor.blackColor,
//                                         fontSize: 14,
//                                       )),
//
//                                 ],
//                               )),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: CMEDWhiteElevatedButton(
//                       'label_save'.tr,
//                       () => {
//                         Get.back(),
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
