import 'package:cmed_user_app_flutter/main/search/presentation/controller/search_home_controller.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/view/item_search_card.dart';
import 'package:cmed_user_app_flutter/main/search/presentation/view/susastho_seba_kendro_list_page.dart';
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
                debugPrint("Family member  from  Health Screening"),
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
                      Get.toNamed(SearchList.PATH),
                    },
                  ),
                  ItemSearchCard(
                    'Hospital',
                    "assets/images/search/hospital.svg",
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchList.PATH),
                    },
                  ),
                  ItemSearchCard(
                    'Blood Bank',
                    "assets/images/search/blood_bank.svg",
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchList.PATH),
                    },
                  ),
                  ItemSearchCard(
                    'Healthy',
                    "assets/images/search/life_style.svg",
                    subTitle: 'Lifestyle',
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchList.PATH),
                    },
                  ),
                  ItemSearchCard(
                      'Ambulance',
                      "assets/images/search/ambulance.svg",
                      onClickAction: () => {
                        // debugPrint("ItemHealthRecordHome click"),
                        Get.toNamed(SearchList.PATH),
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