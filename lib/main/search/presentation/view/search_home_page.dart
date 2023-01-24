import 'package:cmed_user_app_flutter/enum/facility_enum.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/controller/search_home_controller.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/view/item_search_card.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/view/search_list_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/cmed_header_with_back.dart';


class SearchHomePage
    extends GetView<SearchHomeController> {
  static String PATH = '/search_home_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_search'.tr,
              onClickAction: () => {

              },
            ),
            const SizedBox(
              height: 12,
            ),
            Expanded(
              child: GridView(
                shrinkWrap: false,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                ),
                children: [
                  ItemSearchCard(
                    'label_susastho_seba'.tr,
                    "assets/images/search/medicine.svg",
                    subTitle: 'label_kendro'.tr,
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.SUSASTHO_SEBA_KENDRO.name,"assets/images/search/medicine.svg"]),
                    },
                  ),
                  ItemSearchCard(
                    'label_hospital'.tr,
                    "assets/images/search/hospital.svg",
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.HOSPITAL.name,"assets/images/search/hospital.svg"]),

                    },
                  ),
                  ItemSearchCard(
                    'label_blood_bank'.tr,
                    "assets/images/search/blood_bank.svg",
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.BLOOD_BANK.name,"assets/images/search/blood_bank.svg"]),

                    },
                  ),
                  ItemSearchCard(
                    'label_healthy'.tr,
                    "assets/images/search/life_style.svg",
                    subTitle: 'label_lifestyle'.tr,
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.HEALTHY_LIFESTYLE.name,"assets/images/search/life_style.svg"]),

                    },
                  ),
                  ItemSearchCard(
                      'label_ambulance'.tr,
                      "assets/images/search/ambulance.svg",
                      onClickAction: () => {
                        // debugPrint("ItemHealthRecordHome click"),
                        Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.AMBULANCE.name,"assets/images/search/ambulance.svg"]),

                      }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}