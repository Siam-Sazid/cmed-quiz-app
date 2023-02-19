import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../../widget/otp/cmed_simple_header_with_back.dart';
import '../controller/faq_list_controller.dart';
import 'item_faq.dart';

class FaqList extends GetView<FaqListController> {
  static String PATH = '/faq_list';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDSimpleHeaderWithBack(
              'label_faq'.tr,
              onClickAction: () => {
                debugPrint("Family member  from  Faq"),
              },
            ),
            const SizedBox(
              height: 8,
            ),
            Obx(
              () => Expanded(
                child: ListView.builder(
                  itemCount: controller.faqList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ItemFaq(
                      controller.faqList[index],
                      onClickAction: () => {
                        // Get.toNamed(FaqDetails.PATH, arguments: [
                        //   {
                        //     "notificationId":
                        //         controller.notificationList[index].id
                        //   }
                        // ])
                      },
                    );
                  },
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
          ],
        ),
      ),
    );
  }
}
