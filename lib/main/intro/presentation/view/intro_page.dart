import 'package:cmed_user_app_flutter/main/auth/login/presentation/view/login_page.dart';
import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../controller/intro_controller.dart';

class IntroPage extends GetView<IntroController> {
  static String PATH = '/intro_page';

  const IntroPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/intro/welcoming_screen_bg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: IntroductionScreen(
          globalBackgroundColor: Colors.transparent,
          pages: [
            PageViewModel(
              titleWidget: const Padding(
                padding: EdgeInsets.only(top: 64.0),
                child: Text(
                  "Call a doctor (24/7)",
                  style: TextStyle(
                      color: CMEDColor.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
              bodyWidget: SvgPicture.asset(
                "assets/images/intro/welcoming_screen1.svg",
                width: 260,
              ),
            ),
            PageViewModel(
              titleWidget: const Padding(
                padding: EdgeInsets.only(top: 64.0),
                child: Text(
                  "Health Risk assessment",
                  style: TextStyle(
                      color: CMEDColor.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
              bodyWidget: SvgPicture.asset(
                "assets/images/intro/welcoming_screen2.svg",
                width: 260,
              ),
            ),
            PageViewModel(
              titleWidget: const Padding(
                padding: EdgeInsets.only(top: 64.0),
                child: Text(
                  "Personal Health record",
                  style: TextStyle(
                      color: CMEDColor.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
              bodyWidget: SvgPicture.asset(
                "assets/images/intro/welcoming_screen3.svg",
                width: 260,
              ),
            ),
          ],
          showSkipButton: true,
          showNextButton: true,
          dotsDecorator: const DotsDecorator(
            color: CMEDColor.inactiveColor,
            activeColor: CMEDColor.textFieldIconColor,
          ),
          onSkip: () {
            Get.toNamed(LoginPage.PATH);
          },
          next: const Text(
            "Next",
            style: TextStyle(color: CMEDColor.textFieldIconColor, fontSize: 16),
          ),
          skip: const Text(
            "Skip",
            style: TextStyle(
              color: CMEDColor.textFieldIconColor,
              fontSize: 16,
            ),
          ),
          done: const Text(
            "Done",
            style: TextStyle(
              color: CMEDColor.textFieldIconColor,
              fontSize: 16,
            ),
          ),
          onDone: () {
            // On button pressed
            getStorage.write(PrefKey.keyIsOnboardComplete, true);
            Get.toNamed(LoginPage.PATH);
          },
        ),
      ),
    );
  }
}
