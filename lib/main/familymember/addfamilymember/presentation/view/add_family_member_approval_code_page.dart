import 'package:cmed_user_app_flutter/main/auth/signup/presentation/view/sign_up_page.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/color_util.dart';
import '../../../../../widget/cmed_dropdown_view.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/cmed_radio_button.dart';
import '../../../../../widget/cmed_text_field_for_otp.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../controller/add_family_member_approval_code_controller.dart';

class AddFamilyMemberApprovalCodePage extends GetView<AddFamilyMemberApprovalCodeController> {
  static String PATH = '/add_family_member_approval_code_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Add Family Member",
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
                        height: 4.0,
                      ),
                      CMEDDropdownWidget ( [MasterDataDTO(labelEn: 'Sister',value: 0),MasterDataDTO(labelEn:'Brother',value: 1),
                        MasterDataDTO(labelEn:'Daughter',value: 1),MasterDataDTO(labelEn:'Father',value: 1),MasterDataDTO(labelEn:'Mother',value: 1),MasterDataDTO(labelEn:'Son',value: 1),
                      ],dropdownTitle: "Sister",onItemSelected: (item){
                        MasterDataDTO data = item;
                        debugPrint("item: ${data.labelEn} value: ${data.value}");
                      },),

                      const SizedBox(
                        height: 24.0,
                      ),
                       Padding(
                        padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                        child:  Text('label_has_cmed_account'.tr,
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
                        padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                        child: Container(
                          color: CMEDColor.accentBackgroundColor,
                          height: 48,
                          child: CMEDRadioButton((data) {},
                            [
                              MasterDataDTO(labelEn: "Yes", value: 0),
                              MasterDataDTO(labelEn: "No", value: 1)
                            ],
                            isHorizontal: true,),
                        ),
                      ),
                      const SizedBox(
                        height: 24.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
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
              height: 12.0,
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
                    children: [
                      const SizedBox(
                        height: 6.0,
                      ),
                      const Padding(
                        padding:  EdgeInsets.symmetric(vertical: 0.0,horizontal: 12),
                        child: Text("Approval Code",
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
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: CMEDTextFieldForOtp(""),
                            ),
                            const SizedBox(
                              width: 12,
                            ),
                            Expanded(
                              flex: 1,
                              child: CMEDTextFieldForOtp(""),
                            ),
                            const SizedBox(
                              width: 12,
                            ),
                            Expanded(
                              flex: 1,
                              child: CMEDTextFieldForOtp(""),
                            ),
                            const SizedBox(
                              width: 12,
                            ),
                            Expanded(
                              flex: 1,
                              child: TextFormField(
                                  textAlignVertical: TextAlignVertical.center,
                                  keyboardType: TextInputType.number,
                                  maxLength: 1,
                                  textAlign:TextAlign.center,
                                  textInputAction: TextInputAction.done,
                                  style: const TextStyle(color: CMEDColor.textFieldTextColor,fontSize: 14),
                                  obscureText:false,
                                  decoration: const InputDecoration(
                                      counterText: "",
                                      border: InputBorder.none,
                                      hintStyle: TextStyle(color:CMEDColor.textFieldHintColor,fontSize: 14),
                                      fillColor: CMEDColor.accentBackgroundColor,
                                      filled: true)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 6.0,
                      ),
                    ],
                  ),
                ),
              ),
            ),

           const Spacer(),

            Padding(
              padding:
              const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
              child: Row(
                children: [
                  Expanded(
                    child: CMEDWhiteElevatedButton(
                      'Register',
                          () => {
                          Get.toNamed(SignUpPage.PATH)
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