import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/item_screening_record_home.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/controller/screening_report_home_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../../../healthrecord/presentation/view/item_health_record_home.dart';
import 'measurement_selected_options_page.dart';

class ScreeningReportHomePage extends GetView<ScreeningReportHomeController> {
  static String PATH = '/screening_report_home_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Health Screening",
              LoggedUserDTO(),
              onClickAction: () => {
                debugPrint("Family member  from  Health Screening"),
              },
            ),
            const SizedBox(
              height: 12,
            ),
            Expanded(
              child: ListView(
                children: [
                  ItemScreeringRecordHome(
                    "Store Health Record",
                    "assets/images/measurement/store_health_records.svg",
                    subTitle: "Manually enter your health data",
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(MeasurementSelectedOptionsPage.PATH),
                    },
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
