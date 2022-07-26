import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/main/faq/presentation/view/faq_list.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/health_record_home_page.dart';
import 'package:cmed_user_app_flutter/main/notification/presentation/view/notification_list.dart';
import 'package:cmed_user_app_flutter/widget/cmed_password_field.dart';
import 'package:cmed_user_app_flutter/widget/dialog/cmed_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../../widget/cmed_dropdown_view.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../familymember/domain/dto/family_member_dto.dart';
import '../../../signup/presentation/view/sign_up_page.dart';

class LoginPage extends GetView<LoginController> {
  static String PATH = '/login_page';

  LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/home_bg.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 32,
                ),
                Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 12.0),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Column(
                          children: [
                            SvgPicture.asset(
                              "assets/images/language.svg",
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            const Text("English",
                                style: TextStyle(
                                    color: CMEDColor.blackColor,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(
                              height: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        height: 130.0,
                        // width : 120.0,
                        "assets/images/logo.svg",
                        alignment: Alignment.center,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24.0,
                ),
                Row(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(left: 12.0),
                      child: Text("User ID",
                          style: TextStyle(
                            fontSize: 14,
                            color: CMEDColor.blackColor,
                            fontWeight: FontWeight.bold,
                          )),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                  child: CMEDTextField(
                    "User ID",
                    prefixIcon: const Icon(
                      Icons.person,
                      color: CMEDColor.primaryColor,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                Row(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(left: 12.0),
                      child: Text("Password",
                          style: TextStyle(
                            fontSize: 14,
                            color: CMEDColor.blackColor,
                            fontWeight: FontWeight.bold,
                          )),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 4.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0, 0.0, 12.0, 0.0),
                  child: CMEDPasswordField(
                    "Password",
                    prefixIcon: const Icon(
                      Icons.lock,
                      color: CMEDColor.primaryColor,
                    ),
                    suffixIcon: const Icon(
                      Icons.visibility_off,
                      color: CMEDColor.primaryColor,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 24.0,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8.0, horizontal: 12.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: CMEDWhiteElevatedButton(
                          "Login",
                          () => {
                            Get.toNamed(FaqList.PATH)
                            // CMEDDialogs.showDoubleButtonDialog(
                            //     'label_dialog_call_doctor'.tr,
                            //     onPositiveButtonClick: () => {
                            //           CMEDBottomSheetNavigator
                            //               .openCompanySelectionBottomSheet(
                            //                   () => {}, [
                            //             DropdownItem('CMED Health Limited'),
                            //             DropdownItem('CMED Events'),
                            //           ]),
                            //         })
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 16.0,
                ),
                InkWell(
                  onTap: (){
                    CMEDBottomSheetNavigator.openFamilyMemberListBottomSheet(items: [
                      FamilyMember(
                        id: 0,
                        name: 'Samira',
                        relation: 'Self',
                        age: 'Age: 23',
                        contactNumber: '01911-983380'),

                      FamilyMember(
                          id: 1,
                          name: 'Nasima',
                          relation: 'Sister',
                          age: 'Age: 12',
                          contactNumber: '01911-983381'),

                      FamilyMember(
                          id: 2,
                          name: 'Fahmida',
                          relation: 'Sister',
                          age: 'Age: 11',
                          contactNumber: '01911-983380'),

                      FamilyMember(
                          id: 3,
                          name: 'Fahima',
                          relation: 'Sister',
                          age: 'Age: 27',
                          contactNumber: '01911-983380'),

                    ]);
                  },
                  child: const Text(
                    "Forgot password?",
                    style:
                        TextStyle(color: CMEDColor.primaryColor, fontSize: 14.0),
                  ),
                ),
                const SizedBox(
                  height: 24.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "New User?",
                      style: TextStyle(
                          color: CMEDColor.primaryColor, fontSize: 14.0),
                    ),
                    InkWell(
                      onTap: () => {
                        Get.toNamed(SignUpPage.PATH),
                      },
                      child: const Text(
                        " Sign Up",
                        style: TextStyle(
                          color: CMEDColor.primaryColor,
                          fontSize: 14.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Powered By",
                      style: TextStyle(
                        color: CMEDColor.primaryColor,
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      width: 8.0,
                    ),
                    SvgPicture.asset(
                      "assets/images/cmed_logo.svg",
                    ),
                  ],
                ),
                const SizedBox(
                  height: 210.0,
                ),
                Stack(
                  children: const [
                    Padding(
                      padding: EdgeInsets.only(right: 12.0),
                      child: Align(
                        // alignment: Alignment.bottomRight,
                        alignment: AlignmentDirectional.topEnd,
                        child: Text("FAQ",
                            style: TextStyle(
                                color: CMEDColor.whiteColor,
                                fontSize: 14,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 12.0),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Text("Contact us",
                            style: TextStyle(
                                color: CMEDColor.whiteColor,
                                fontSize: 14,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
