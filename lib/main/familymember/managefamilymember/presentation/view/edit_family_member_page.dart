import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../widget/cmed_dropdown_view.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/dialog/cmed_dialog.dart';
import '../../../../auth/login/domain/dto/user_dto.dart';
import '../../../addfamilymember/presentation/view/add_family_member_approval_code_page.dart';
import '../controller/edit_family_member_controller.dart';

class EditFamilyMemberPage extends GetView<EditFamilyMemberController> {
  static String PATH = '/edit_family_member_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Edit Family Member",
              LoggedUserDTO(),
              onClickAction: () => {
                debugPrint("Family member  from  Blood Pressure"),
              },
            ),
            const SizedBox(
              height: 12,
            ),

            Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                radius: 48,
                backgroundColor: Colors.grey.shade100,
                backgroundImage:
                const AssetImage('assets/images/profile_demo.png'),
              ),
            ),
            const SizedBox(
              height: 12,
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Card(
                    shadowColor: CMEDColor.primaryColor,
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[

                          const SizedBox(
                            height: 16.0,
                          ),
                           Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: Text('label_phone_num'.tr,
                              style: const TextStyle(
                                fontSize: 14.0,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              ),),
                          ),
                          const SizedBox(
                            height: 4.0,
                          ),
                          Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: CMEDTextField(""),
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),

                           Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: Text('label_first_name_for_edit'.tr,
                              style: const TextStyle(
                                fontSize: 14.0,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              ),),
                          ),
                          const SizedBox(
                            height: 4.0,
                          ),
                          Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: CMEDTextField(""),
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),
                           Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: Text('label_last_name'.tr,
                              style:const TextStyle(
                                fontSize: 14.0,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              ),),
                          ),
                          const SizedBox(
                            height: 4.0,
                          ),
                          Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: CMEDTextField(""),
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),

                           Padding(
                            padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: Text('label_email_id'.tr,
                              style: const TextStyle(
                                fontSize: 14.0,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              ),),
                          ),
                          const SizedBox(
                            height: 4.0,
                          ),
                          Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: CMEDTextField(""),
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),

                           Padding(
                            padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: Text('label_date_of_birth'.tr,
                              style: const TextStyle(
                                fontSize: 14.0,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              ),),
                          ),
                          const SizedBox(
                            height: 4.0,
                          ),
                          Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: CMEDTextField("",suffixIcon: const Icon(Icons.date_range_rounded),),
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),

                           Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: Text('label_age'.tr,
                              style: const TextStyle(
                                fontSize: 14.0,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              ),),
                          ),
                          const SizedBox(
                            height: 4.0,
                          ),
                          Padding(
                            padding:  const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: CMEDTextField("",),
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),

                           Padding(
                            padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: Text('label_gender'.tr,
                              style: const TextStyle(
                                fontSize: 14.0,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              ),),
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),
                          CMEDDropdownWidget ( [DropdownItem('Male',value: 0),DropdownItem('Female',value: 1),
                          ],dropdownTitle: "Gender",onItemSelected: (item){
                            DropdownItem data = item;
                            debugPrint("item: ${data.label} value: ${data.value}");
                          },),
                          const SizedBox(
                            height: 12.0,
                          ),

                           Padding(
                            padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                            child: Text('label_relationship'.tr,
                              style:const TextStyle(
                                fontSize: 14.0,
                                color: CMEDColor.blackColor,
                                fontWeight: FontWeight.bold,
                              ),),
                          ),
                          const SizedBox(
                            height: 8.0,
                          ),
                          CMEDDropdownWidget ( [DropdownItem('Sister',value: 0),DropdownItem('Brother',value: 1),
                            DropdownItem('Daughter',value: 1),DropdownItem('Father',value: 1),DropdownItem('Mother',value: 1),DropdownItem('Son',value: 1),
                          ],dropdownTitle: "Sister",onItemSelected: (item){
                            DropdownItem data = item;
                            debugPrint("item: ${data.label} value: ${data.value}");
                          },),
                          const SizedBox(
                            height: 8.0,
                          ),


                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 8,
            ),
            // const Spacer(),
            Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteElevatedButton(
                      'label_update'.tr,
                          () => {

                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}