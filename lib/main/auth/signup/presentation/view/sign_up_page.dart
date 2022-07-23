import 'package:cmed_user_app_flutter/main/auth/signup/presentation/controller/sign_up_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';

class SignUpPage extends GetView<SignUpController> {
  static String PATH = '/sign_up_page';

  SignUpPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/background.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 16.0,
                ),
                // SvgPicture.asset(
                //   "assets/images/logo.svg",
                // ),
                const Text("Sign Up",
                    style: TextStyle(
                      fontSize: 16,
                      color: CMEDColor.primaryColor,
                      fontWeight: FontWeight.bold,
                    ))
,

                const SizedBox(
                  height: 24.0,
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
                  child: Container(
                    color: CMEDColor.accentBackgroundColor,
                    height: 48,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Image.asset(
                            width : 48.0,
                            "assets/images/bd.png",
                          ),
                        ),
                        const Expanded(
                            flex: 7,
                            child: TextField(textAlignVertical: TextAlignVertical.center,
                                style: TextStyle(color: CMEDColor.textFieldTextColor,fontSize: 14),
                                obscureText:false,
                                decoration: InputDecoration(
                                    hintText:"Contact Number",
                                    border: InputBorder.none,
                                    prefixIcon: Icon(Icons.arrow_drop_down_outlined,
                                        color: CMEDColor.primaryColor,),
                                    hintStyle:  TextStyle(color:CMEDColor.textFieldHintColor,fontSize: 14),
                                    fillColor: CMEDColor.accentBackgroundColor,
                                    filled: true)),
                            ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
                  child: CMEDTextField("Password*",
                    suffixIcon: const Icon(Icons.visibility_off,color: CMEDColor.primaryColor,),),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
                  child: CMEDTextField("Confirm Password*",
                    suffixIcon: const Icon(Icons.visibility_off,color: CMEDColor.primaryColor,),),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
                  child: CMEDTextField("First Name*",
                    ),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
                  child: CMEDTextField("Last Name",
                  ),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
                  child: CMEDTextField("Date of Birth",
                    suffixIcon: const Icon(Icons.calendar_today,color: CMEDColor.primaryColor,),),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
                  child: CMEDTextField("Year/ Month/ Day*",
                  ),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
                  child: CMEDTextField("Gender",
                    suffixIcon: const Icon( Icons.arrow_drop_down_outlined,color: CMEDColor.primaryColor,),),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0,0.0,12.0,0.0),
                  child: CMEDTextField("Blood Group",
                    suffixIcon: const Icon( Icons.arrow_drop_down_outlined,color: CMEDColor.primaryColor,),),
                ),

              ],

            ),
          ),

        ),

      ),
    );
  }
}