


import 'package:cmed_user_app_flutter/main/childconsultants/presentation/controller/child_consultants_home_controller.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/iq_questions_page.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/iq_table_page.dart';
import 'package:cmed_user_app_flutter/main/childconsultants/presentation/view/item_child_consultants_card.dart';
//import 'package:cmed_user_app_flutter/main/payment/presentation/view/item_payment.dart';
//import 'package:cmed_user_app_flutter/utils/url_utils.dart';
import 'package:cmed_user_app_flutter/widget/cmed_header_with_back.dart';
import 'package:get/get.dart';



import 'package:flutter/material.dart';

class ChildConsultantHomePage extends GetView<ChildConsultantsHomeController> {
  static String PATH = '/child_consultants_home_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_child_consultants'.tr,
            ),
            const SizedBox(
              height: 8,
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4.0),
              child: ChildConsultantsCard('label_check_your_childs_iq' .tr,
                  "assets/images/payment/ic_ekpay.png",
                  onClickAction:()=>{
                    Get.toNamed(IqQuestionsPage.PATH),

                  }
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical: 4.0),
              child: ChildConsultantsCard('label_iq_table'.tr,
                  "assets/images/payment/ic_ekpay.png",
                  onClickAction:()=>{
                    Get.toNamed(IqTablePage.PATH),

                  }
              ),
            ),
          ],
        ),
      ),
    );
  }
}