import 'package:cmed_user_app_flutter/main/auth/login/presentation/controller/login_controller.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/screening_report_home_page.dart';
import 'package:cmed_user_app_flutter/widget/cmed_primary_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../utils/text_utils.dart';
import '../../../../../widget/cmed_header_without_back.dart';
import '../../../../../widget/dialog/cmed_dialog.dart';
import '../../../../healthrecord/presentation/view/health_record_home_page.dart';
import '../../../../search/presentation/view/search_home_page.dart';
import '../../domain/dto/user_dto.dart';

class LoginPage extends GetView<LoginController> {
  static String PATH = '/login_page';

  LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CMEDHeaderWithoutBack(
              UserDTO(fullName: "Eram Noor",contactNumber: "01911-983336"),notificationCount:80,
            ),
            const SizedBox(
              height: 16,
            ),
            Obx(
              () => Visibility(
                visible: controller.isLoading.value,
                child: Container(
                    alignment: Alignment.topCenter,
                    margin: const EdgeInsets.only(top: 20),
                    child: const CircularProgressIndicator()),
              ),
            ),
            CMEDPrimaryElevatedButton(
              'Login',
              // () => {
              // CMEDDialogs.showDoubleButtonDialog('label_dialog_call_doctor'.tr),
              //   // Get.toNamed(ScreeningReportHomePage.PATH)
              //
              // },
              () => {Get.toNamed(SearchHomePage.PATH)},
              width: 320,
            ),
            const SizedBox(
              height: 8,
            ),
            CMEDPrimaryElevatedButton(
              'Health Record',
              () => {Get.toNamed(HealthRecordHomePage.PATH)},
              width: 320,
            ),
          ],
        ),
      ),
    );
  }
}
