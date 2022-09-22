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
              "Search",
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
                    'Susastho Seba',
                    "assets/images/search/medicine.svg",
                    subTitle: 'Kendro',
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.SUSASTHO_SEBA_KENDRO.name,"assets/images/search/medicine.svg"]),
                    },
                  ),
                  ItemSearchCard(
                    'Hospital',
                    "assets/images/search/hospital.svg",
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.HOSPITAL.name,"assets/images/search/hospital.svg"]),

                    },
                  ),
                  ItemSearchCard(
                    'Blood Bank',
                    "assets/images/search/blood_bank.svg",
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.BLOOD_BANK.name,"assets/images/search/blood_bank.svg"]),

                    },
                  ),
                  ItemSearchCard(
                    'Healthy',
                    "assets/images/search/life_style.svg",
                    subTitle: 'Lifestyle',
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.HEALTHY_LIFESTYLE.name,"assets/images/search/life_style.svg"]),

                    },
                  ),
                  ItemSearchCard(
                      'Ambulance',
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