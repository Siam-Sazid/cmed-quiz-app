import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_primary_elevated_button.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../../widget/cmed_password_field.dart';
import '../../../../../widget/cmed_radio_button.dart';
import '../../../../../widget/cmed_text_field.dart';
import '../../../../../widget/cmed_white_elevated_button.dart';
import '../../../../../widget/cmed_white_elevated_icon_button.dart';
import '../../../../home/presentation/view/item_service_card.dart';

class LoginPage extends GetView<LoginController> {
  static String PATH = '/login_page';

  LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: CMEDColor.backgroundColor,
        margin: const EdgeInsets.all(10.0),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              Obx(
                () => Visibility(
                  visible: controller.isLoading.value,
                  child: Container(
                      alignment: Alignment.topCenter,
                      margin: const EdgeInsets.only(top: 20),
                      child: const CircularProgressIndicator()),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: CMEDTextField(
                  'User ID',
                  prefixIcon: const Icon(
                    Icons.person,
                    color: CMEDColor.textFieldIconColor,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: CMEDPasswordField(
                  'Password',
                  suffixIcon: const Icon(
                    Icons.visibility_off,
                    color: CMEDColor.textFieldIconColor,
                  ),
                  prefixIcon: const Icon(
                    Icons.lock,
                    color: CMEDColor.textFieldIconColor,
                  ),
                ),
              ),
              CMEDWhiteElevatedButton(
                'Login',
                () => {
                  controller.login("userName", "password"),
                },
                width: 320,
              ),
              const SizedBox(
                height: 8,
              ),
              CMEDPrimaryElevatedButton(
                'Login',
                () => {
                  controller.login("userName", "password"),
                },
                width: 320,
              ),
              const SizedBox(
                height: 8,
              ),
              CMEDWhiteIconElevatedButton(
                'Back',
                () => {},
                Icons.arrow_back,
                width: 120,
              ),
              const SizedBox(
                height: 8,
              ),
              ItemServiceCard(
                'Call a Doctor',
                "assets/images/home/home_call_a_doctor.svg",
                subTitle: "(24/7)",
              ),
              const SizedBox(
                height: 8,
              ),
              ItemServiceCard(
                'Health',
                "assets/images/home/home_health_records.svg",
                subTitle: "Records",
                onClickAction: ()=> {
                  print(" Health Records"),
                },
              ),
              CMEDRadioButton(
                (selectedItem) {
                  if (kDebugMode) {
                    print(
                        "selectedItem in page:  ${selectedItem.label} value: ${selectedItem.value}");
                  }
                },
                [RadioItem("Yes", value: 0), RadioItem("No", value: 1)],
                isHorizontal: true,
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
