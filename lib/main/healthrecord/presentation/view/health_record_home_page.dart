import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/lab_report_list.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/prescription_list.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/ads/cmed_video_ads.dart';
import '../../../../widget/ads/dto/cmed_add_dto.dart';
import '../controller/health_record_home_controller.dart';
import 'item_health_record_home.dart';
import 'my_health.dart';
import 'screening_report_list.dart';

class HealthRecordHomePage extends GetView<HealthRecordController> {
  static String PATH = '/health_record_home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              "Health Records",
              UserDTO(),
              onClickAction: () => {
                debugPrint("Family member  from  Health Records"),
              },
            ),
            const SizedBox(
              height: 12,
            ),
            Expanded(
              child: ListView(
                children: [
                  ListView(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      ItemHealthRecordHome(
                        "My Prescription",
                        "assets/images/healthrecord/ic_prescription_rx.svg",
                        onClickAction: () => {
                          debugPrint("ItemMyPrescription click"),
                          Get.toNamed(
                            PrescriptionList.PATH,
                          )
                        },
                      ),
                      ItemHealthRecordHome(
                        "My Lab Report",
                        "assets/images/healthrecord/ic_lab_report.svg",
                        onClickAction: () => {
                          debugPrint("ItemMyLabReport click"),
                          Get.toNamed(
                            LabReportList.PATH,
                          )
                        },
                      ),
                      ItemHealthRecordHome(
                        "Screening Report",
                        "assets/images/healthrecord/ic_screening_report.svg",
                        onClickAction: () => {
                          debugPrint("ItemScreeningReport click"),
                          Get.toNamed(
                            ScreeningReportList.PATH,
                          )
                        },
                      ),
                      ItemHealthRecordHome(
                        "My Health",
                        "assets/images/healthrecord/ic_my_health.svg",
                        onClickAction: () => {
                          debugPrint("ItemMyHealth click"),
                          Get.toNamed(
                            MyHealth.PATH,
                          )
                        },
                      ),
                    ],
                  ),
                  ListView(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    children: [
                      ItemCmedVideoAds(
                        CmedAddDTO(
                            id: 0,
                            title: 'How to store your health data?',
                            image: 'assets/images/healthrecord/img_cmed_add_1.png',
                            url: 'https://www.youtube.com/watch?v=NOjcNOJhsio'),
                        onClickAction: () => {
                          debugPrint("ItemCmedVideoAds click"),
                        },
                      ),
                      ItemCmedVideoAds(
                        CmedAddDTO(
                            id: 1,
                            title: 'How to store your health data?',
                            image: 'assets/images/healthrecord/img_cmed_add_2.png',
                            url: 'https://www.youtube.com/watch?v=NOjcNOJhsio'),
                        onClickAction: () => {
                          debugPrint("ItemCmedVideoAds click"),
                        },
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
