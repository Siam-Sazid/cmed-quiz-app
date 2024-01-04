import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/item_result_page.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back_without_username.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/iq_questions_controller.dart';
import 'package:get/get.dart';

// class ResultPage extends StatelessWidget {
//   static String PATH ='/result_page';
//   final IqQuestionsController iqQuestionsController = Get.put(IqQuestionsController());
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//
//       body: SafeArea(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CMEDHeaderWithBackWithOutUserName(
//               iqQuestionsController.title,
//             ),
//           //  ItemResultsPage(mentalAge: , iq: iq)
//           // ItemResultsPage(mentalAge:  , iq: iq)
//             // Obx(() => ItemResultsPage(
//             //
//             //
//             // )),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
class ResultPage extends GetView<IqQuestionsController>{


  static String PATH ='/result_page';
  final IqQuestionsController iqQuestionsController = Get.put(IqQuestionsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(

     body: SafeArea(
       child: Column(
         children: [
           CMEDHeaderWithBackWithOutUserName(
             controller.title,
           ),

         Expanded(
           child: ItemResultsPage(
             mentalAge: controller.mentalAge,
             iq: controller.iq,
           
           ),
         )


         ],




       ),



     ),






   );
  }







}