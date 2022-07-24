import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/screening_report_home_page.dart';
import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';
import 'package:cmed_user_app_flutter/widget/cmed_primary_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../../../../utils/color_util.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_header_without_back.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../../../widget/dialog/cmed_dialog.dart';
import '../../../../healthrecord/presentation/view/health_record_home_page.dart';
import '../../../../home/presentation/view/home_page.dart';
import '../../../../search/presentation/view/search_home_page.dart';
import '../../../signup/presentation/view/sign_up_page.dart';
import '../../domain/dto/user_dto.dart';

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
                // SvgPicture.asset(
                //   "assets/images/logo.svg",
                // ),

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
                // Padding(
                //   padding:
                //   const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                //   child: Card(
                //     elevation: 2,
                //       color: CMEDColor.accentBackgroundColor,
                //     shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(8.0),),
                //       child: const TextField(textAlignVertical: TextAlignVertical.center,
                //           cursorColor: CMEDColor.primaryColor,
                //           style: TextStyle(color: CMEDColor.textFieldTextColor,fontSize: 14),
                //           obscureText:false,
                //           decoration: InputDecoration(
                //               hintText:"User ID",
                //               border: InputBorder.none,
                //               hintStyle: TextStyle(color:CMEDColor.textFieldHintColor,fontSize: 14),
                //               // fillColor: CMEDColor.accentBackgroundColor,
                //               filled: true,
                //           prefixIcon:Icon(Icons.person,color: CMEDColor.primaryColor,) )),
                //   ),
                // ),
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
                  child: CMEDTextField(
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
                // Padding(
                //   padding:
                //   const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
                //   child: Card(
                //     elevation: 2,
                //     color: CMEDColor.accentBackgroundColor,
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(8.0),),
                //     child: const TextField(textAlignVertical: TextAlignVertical.center,
                //         style: TextStyle(color: CMEDColor.textFieldTextColor,fontSize: 14),
                //         obscureText:false,
                //         decoration: InputDecoration(
                //             hintText:"Password",
                //             border: InputBorder.none,
                //             hintStyle: TextStyle(color:CMEDColor.textFieldHintColor,fontSize: 14),
                //             // fillColor: CMEDColor.accentBackgroundColor,
                //             filled: true,
                //             prefixIcon:Icon(Icons.lock,color: CMEDColor.primaryColor,),
                //         suffixIcon: Icon(Icons.visibility_off,color: CMEDColor.primaryColor,))),
                //   ),
                // ),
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
                            Get.toNamed(HomePage.PATH),
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 16.0,
                ),

                const Text(
                  "Forgot password?",
                  style:
                      TextStyle(color: CMEDColor.primaryColor, fontSize: 14.0),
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
