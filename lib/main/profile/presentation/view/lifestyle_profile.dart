import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
class LifeStyleProfilePage extends StatelessWidget {
   LifeStyleProfilePage({Key? key}) : super(key: key);

   @override
   Widget build(BuildContext context) {
     return Scaffold(
       body: SafeArea(
         child: SingleChildScrollView(
           child: Column(
             children: [
               const SizedBox(
                 height: 4,
               ),
               Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0.0),
                 child: Card(
                   shadowColor: CMEDColor.primaryColor,
                   elevation: 2,
                   child: Padding(
                     padding: const EdgeInsets.all(16.0),
                     child: Row(
                       children: [
                         Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           mainAxisAlignment: MainAxisAlignment.start,

                           children: <Widget>[
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 2.0),
                               child: Text(
                                 'label_smoking_habits'.tr,
                                 style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                               ),
                             ),
                             const SizedBox(
                               height: 4,
                             ),
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 2.0),
                               child: Text(
                                 "Yes",
                                 style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                               ),
                             ),
                             const SizedBox(
                               height: 8,
                             ),
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 2.0),
                               child: Text(
                                 'label_alcohol_consumption'.tr,
                                 style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                               ),
                             ),
                             const SizedBox(
                               height: 4,
                             ),
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 2.0),
                               child: Text(
                                 "Yes",
                                 style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                               ),
                             ),
                             const SizedBox(
                               height: 8,
                             ),
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 2.0),
                               child: Text(
                                 'label_activity_level'.tr,
                                 style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                               ),
                             ),
                             const SizedBox(
                               height: 4,
                             ),
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 2.0),
                               child: Text(
                                 "Low",
                                 style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                               ),
                             ),
                             const SizedBox(
                               height: 8,
                             ),
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 2.0),
                               child: Text(
                                 'label_food_preference'.tr,
                                 style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                               ),
                             ),
                             const SizedBox(
                               height: 4,
                             ),
                             Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 2.0),
                               child: Text(
                                 "Non-vegetarian",
                                 style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                               ),
                             ),
                             const SizedBox(
                               height: 6,
                             ),
                           ],
                         ),
                       ],
                     ),
                   ),
                 ),
               ),

             ],
           ),
         ),
       ),
     );
   }
}
