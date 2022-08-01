import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_text_field.dart';
import '../../../../widget/dialog/cmed_input_dialog.dart';
class PersonalProfilePage extends StatelessWidget {
   PersonalProfilePage({Key? key}) : super(key: key);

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
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       mainAxisAlignment: MainAxisAlignment.start,
                       children: <Widget>[

                         Row(
                           crossAxisAlignment: CrossAxisAlignment.center,
                           mainAxisAlignment: MainAxisAlignment.start,
                           children: [
                             const SizedBox(
                               width: 2,
                             ),
                             Expanded(
                                 flex: 7,
                                 child: Text('label_change_your_profile_picture'.tr,
                                     style: const TextStyle(
                                         color: CMEDColor.blackColor,
                                         fontSize: 14,
                                         fontWeight: FontWeight.bold))),
                             const SizedBox(
                               width: 8,
                             ),
                             Expanded(
                               flex: 1,
                               child: CircleAvatar(
                               radius: 28,
                               backgroundColor: Colors.grey.shade100,
                               backgroundImage:
                               const AssetImage('assets/images/profile_demo.png'),
                             ),
                             ),
                           ],
                         ),

                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_first_name_for_edit'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         InkWell(
                           onTap:  () => {
                             CMEDInputDialogs.showDoubleButtonDialog(
                                 'Edit Your Name',
                                 nameTitle :  'label_first_name_for_edit'.tr,

                             ),
                           },
                           child: Padding(
                             padding: const EdgeInsets.symmetric(horizontal: 2.0),
                             child: Text(
                               "Eram",
                               style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                             ),
                           ),
                         ),
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_last_name'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "Noor",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),
                         ),
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_email_id'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "Noor@gamil.com",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),
                         ),
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_nid'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "1213234",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),
                         ),
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_gender'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "Male",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),
                         ),
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_date_of_birth'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "12-1-2132",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),
                         ),
                         //new field
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_blood_group'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "A+",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),
                         ),
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_height'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "5ft 2 in",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),
                         ),
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_address'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "Dhaka",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),
                         ),
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_occupation'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "Engineer",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),
                         ),
                         const SizedBox(
                           height: 8,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             'label_organization'.tr,
                             style: CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                           ),
                         ),
                         const SizedBox(
                           height: 4,
                         ),
                         Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 2.0),
                           child: Text(
                             "CMED",
                             style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                           ),

                         ),
                         const SizedBox(
                           height: 6,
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
