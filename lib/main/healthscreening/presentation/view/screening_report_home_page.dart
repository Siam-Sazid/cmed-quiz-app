import 'package:cmed_user_app_flutter/main/healthscreening/presentation/view/item_screening_record_home.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/presentation/controller/screening_report_home_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../utils/color_util.dart';
import '../../../healthrecord/presentation/view/item_health_record_home.dart';

class ScreeningReportHomePage extends GetView<ScreeningReportHomeController> {
  static String PATH = '/screening_report_list_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: CMEDColor.backgroundColor,
        margin: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            ItemScreeringRecordHome(
              "Store health record",
              "assets/images/healthrecord/ic_prescription_rx.svg",
              "manually enter your health data",
              onClickAction: () => {
                debugPrint("ItemHealthRecordHome click"),
              },
            ),
          ],
        ),
      ),
    );
  }
  
}