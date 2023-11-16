import 'package:cmed_user_app_flutter/enum/facility_enum.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/child_consultants_home_controller.dart';
//import 'package:cmed_user_app_flutter/main/search/presentation/controller/search_home_controller.dart';
//import 'package:cmed_user_app_flutter/main/search/presentation/view/item_search_card.dart';
//import 'package:cmed_user_app_flutter/main/search/presentation/view/search_list_page.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/item_child_consultants_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/cmed_header_with_back.dart';
import '../../../search/presentation/view/item_search_card.dart';
import '../../../search/presentation/view/search_list_page.dart';
import '../../../search/presentation/view/item_search_card.dart';


class ChildConsultantHomePage extends GetView<ChildConsultantsHomeController> {
  static String PATH = '/child_consultants_home_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
                'label_search'.tr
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
                  ItemChildConsultantsCard(
                    'label_susastho_seba'.tr,
                    "assets/images/search/medicine.svg",
                    subTitle: 'label_kendro'.tr,
                    onClickAction: () => {
                      // debugPrint("ItemHealthRecordHome click"),
                      Get.toNamed(SearchListPage.PATH,arguments: [FacilityEnum.SUSASTHO_SEBA_KENDRO.name,"assets/images/search/medicine.svg"]),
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