import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/presentation/controller/add_family_member_controller.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../../widget/cmed_dropdown_view.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_radio_button.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/dialog/cmed_dialog.dart';
import '../../../../auth/login/domain/dto/user_dto.dart';

class AddFamilyMemberPage extends GetView<AddFamilyMemberController> {
  static String PATH = '/add_family_member_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CMEDHeaderWithBack(
                "Add Family Member",
                UserDTO(),
                onClickAction: () => {
                  debugPrint("Family member  from  Blood Pressure"),
                },
              ),
              const SizedBox(
                height: 12,
              ),
              Padding(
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
                          height: 6.0,
                        ),
                        const Padding(
                          padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                          child: Text("Relationship",
                          style: TextStyle(
                            fontSize: 14.0,
                            color: CMEDColor.blackColor,
                            fontWeight: FontWeight.bold,
                          ),),
                        ),
                        const SizedBox(
                          height: 4.0,
                        ),
                        CMEDDropdownWidget ( [DropdownItem('Sister',value: 0),DropdownItem('Brother',value: 1),
                          DropdownItem('Daughter',value: 1),DropdownItem('Father',value: 1),DropdownItem('Mother',value: 1),DropdownItem('Son',value: 1),
                        ],dropdownTitle: "Sister",onItemSelected: (item){
                          DropdownItem data = item;
                          debugPrint("item: ${data.label} value: ${data.value}");
                        },),

                        const SizedBox(
                          height: 24.0,
                        ),
                        const Padding(
                          padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                          child: Text("Has CMED Account",
                            style: TextStyle(
                              fontSize: 14.0,
                              color: CMEDColor.blackColor,
                              fontWeight: FontWeight.bold,
                            ),),
                        ),
                        const SizedBox(
                          height: 4.0,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                          child: Container(
                            color: CMEDColor.accentBackgroundColor,
                            height: 48,
                            child: CMEDRadioButton((data) {},
                              [
                                RadioItem("Yes", value: 0),
                                RadioItem("No", value: 1)
                              ],
                              isHorizontal: true,),
                          ),
                        ),
                        const SizedBox(
                          height: 24.0,
                        ),
                        const Padding(
                          padding:  EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                          child: Text("Phone number",
                            style: TextStyle(
                              fontSize: 14.0,
                              color: CMEDColor.blackColor,
                              fontWeight: FontWeight.bold,
                            ),),
                        ),
                        const SizedBox(
                          height: 4.0,
                        ),
                        Padding(
                          padding:  EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                          child: CMEDTextField("0162434343"),
                        ),
                        const SizedBox(
                          height: 6.0,
                        ),


                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 340.0,
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.all(5),
                  width: double.infinity,
                  child: Padding(
                    padding:
                    const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: CMEDWhiteElevatedButton(
                            'label_next'.tr,
                                () => {
                                  CMEDDialogs.showDoubleButtonDialog(
                                      'will be added as your family member',
                                      centerImageUrl:'assets/images/family_member.svg',
                                      onPositiveButtonClick: () => {
                                        CMEDBottomSheetNavigator
                                            .openCompanySelectionBottomSheet(
                                                () => {}, [
                                          DropdownItem('CMED Health Limited'),
                                          DropdownItem('CMED Events'),
                                        ]),
                                      })
                            },
                          ),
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