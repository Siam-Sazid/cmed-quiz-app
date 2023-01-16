import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/dialog/cmed_dropdown_dialog.dart';
import '../../../../widget/dialog/cmed_input_dialog.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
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
                             InkWell(
                               onTap: () => {
                                 CMEDDropdownDialog.showDropdownListDialog(
                                     'label_smoking_habits'.tr,
                                     [
                                       MasterDataDTO(labelEn: "Yes", value: 1),
                                       MasterDataDTO(labelEn: "No", value: 0)
                                     ],
                                     MasterDataDTO(labelEn: "No", value: 0),
                                     onItemSelected: (data) {
                                       //
                                     }
                                 ),
                               },
                               child: Column(
                                 mainAxisAlignment: MainAxisAlignment.start,
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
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
                                       'Yes',
                                       style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                     ),
                                   ),
                                 ],
                               ),
                             ),

                             const SizedBox(
                               height: 16,
                             ),
                             InkWell(
                               onTap: () => {
                                 CMEDDropdownDialog.showDropdownListDialog(
                                     'label_alcohol_consumption'.tr,
                                     [
                                       MasterDataDTO(labelEn: "Yes", value: 1),
                                       MasterDataDTO(labelEn: "No", value: 0)
                                     ],
                                     MasterDataDTO(labelEn: "No", value: 0),
                                     onItemSelected: (data) {
                                       //
                                     }
                                 ),
                               },
                               child: Column(
                                 mainAxisAlignment: MainAxisAlignment.start,
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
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
                                       'Yes',
                                       style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                     ),
                                   ),
                                 ],
                               ),
                             ),


                             const SizedBox(
                               height: 16,
                             ),
                             InkWell(
                               onTap: () => {
                                 CMEDDropdownDialog.showDropdownListDialog(
                                     'label_activity_level'.tr,
                                     [
                                       MasterDataDTO(labelEn: "Yes", value: 1),
                                       MasterDataDTO(labelEn: "No", value: 0)
                                     ],
                                     MasterDataDTO(labelEn: "No", value: 0),
                                     onItemSelected: (data) {
                                       //
                                     }
                                 ),
                               },
                               child: Column(
                                 mainAxisAlignment: MainAxisAlignment.start,
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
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
                                       'Yes',
                                       style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                     ),
                                   ),
                                 ],
                               ),
                             ),

                             const SizedBox(
                               height: 16,
                             ),
                             InkWell(
                               onTap: () => {
                                 CMEDDropdownDialog.showDropdownListDialog(
                                     'label_food_preference'.tr,
                                     [
                                       MasterDataDTO(labelEn: "Yes", value: 1),
                                       MasterDataDTO(labelEn: "No", value: 0)
                                     ],
                                     MasterDataDTO(labelEn: "No", value: 0),
                                     onItemSelected: (data) {
                                       //
                                     }
                                 ),
                               },
                               child: Column(
                                 mainAxisAlignment: MainAxisAlignment.start,
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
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
                                       'Yes',
                                       style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                     ),
                                   ),
                                 ],
                               ),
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
