import 'package:cmed_user_app_flutter/main/familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';
import 'package:cmed_user_app_flutter/main/familymember/managefamilymember/presentation/view/item_manage_family_member.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../widget/cmed_header_with_back.dart';
import '../../../../../widget/no_data_available.dart';

class ManageFamilyMemberPage extends GetView<ManageFamilyMemberController> {
  static String PATH = '/manage_family_member_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_manage_family_member'.tr,
            ),
           Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Stack(children: [
                   Obx(() =>  Visibility(
                      visible: controller.familyMemberList.isNotEmpty,
                      child: ListView.builder(
                        itemCount: controller.familyMemberList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return ItemManageFamilyMember(
                            controller.familyMemberList[index],
                          );
                        },
                      ),
                   ), ),
                    Obx(() => Visibility(visible: controller.isLoading.value, child: const Center(child: CircularProgressIndicator()))),
                  ]),
                ),
              ),

            Obx(
              () => Visibility(
                  visible: controller.familyMemberList.isEmpty,
                  child: const SizedBox(
                    height: 8.0,
                  )),
            ),
            Obx(
              () => Visibility(
                  visible: !controller.isLoading.isTrue && controller.familyMemberList.isEmpty,
                  child: NoDataView(
                    message: 'message_no_family_member'.tr,
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
