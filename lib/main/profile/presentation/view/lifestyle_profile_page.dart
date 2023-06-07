import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../enum/activity_level_enum.dart';
import '../../../../enum/food_preference_enum.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/dialog/cmed_dropdown_dialog.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../sidemenu/menu_dashboard_page.dart';
import '../controller/lifestyle_profile_controller.dart';
class LifeStyleProfilePage extends GetView<LifeStyleProfileController> {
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
                                 if(!controller.isLoading.value){
                                   controller.initData(),
                                   CMEDDropdownDialog.showSmokingHabitsDropdownListDialog(),
                                 }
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
                                     child: Obx(()=>Text(
                                       controller.smocking.value,
                                       style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                     )),
                                   ),
                                 ],
                               ),
                             ),

                             const SizedBox(
                               height: 16,
                             ),
                             InkWell(
                               onTap: () => {
                                 controller.initData(),
                                 CMEDDropdownDialog.showAlcoholConsumptionDropdownListDialog(),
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
                                     child: Obx(()=>Text(
                                       controller.alcoholConsumption.value,
                                       style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                     )),
                                   ),
                                 ],
                               ),
                             ),


                             const SizedBox(
                               height: 16,
                             ),
                             Obx(()=>InkWell(
                               onTap: () => {
                                 if(!controller.isLoading.value){
                                   controller.initData(),
                                   CMEDDropdownDialog.showDropdownListDialog(
                                       'label_activity_level'.tr,
                                       controller.activityLevelList,
                                       controller.selecteedActivityLevel.value,
                                       onItemSelected: (data) {
                                         controller.selecteedActivityLevel.value = data;
                                         if(data != null) controller.updateActivityLevelProfile();
                                       },
                                       sorting: false
                                   ),
                                 }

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
                                       getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? controller.selecteedActivityLevel.value.labelEn??"N/A": controller.selecteedActivityLevel.value.labelBn??"N/A",
                                       style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                     ),
                                   ),
                                 ],
                               ),
                             )),

                             const SizedBox(
                               height: 16,
                             ),
                             Obx(()=>InkWell(
                               onTap: () => {
                                 if(!controller.isLoading.value){
                                   controller.initData(),
                                   CMEDDropdownDialog.showDropdownListDialog(
                                       'label_food_preference'.tr,
                                       controller.foodPreferenceList,
                                       controller.selecteedFoodPreference.value,
                                       onItemSelected: (data) {
                                         controller.selecteedFoodPreference.value = data;
                                         if(data != null) controller.updateFoodPreferenceProfile();
                                       }
                                   ),
                                 }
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
                                       getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? controller.selecteedFoodPreference.value.labelEn??"N/A" :controller.selecteedFoodPreference.value.labelBn??"N/A",
                                       style: CMEDTextUtils.inputTextLabelStyleForProfileValue,
                                     ),
                                   ),
                                 ],
                               ),
                             )),
                           ],
                         ),
                       ],
                     ),
                   ),
                 ),
               ),

               Obx(() => Visibility(visible: controller.isLoading.value,
                   child: const Center(child: CircularProgressIndicator(color: CMEDColor.colorGreen,))
               )),

             ],
           ),
         ),
       ),
     );
   }
}
