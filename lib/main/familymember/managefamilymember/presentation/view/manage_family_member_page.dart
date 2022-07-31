import 'package:cmed_user_app_flutter/main/familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';
import 'package:cmed_user_app_flutter/main/familymember/managefamilymember/presentation/view/item_manage_family_member.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../../../utils/color_util.dart';
import '../../../../../widget/cmed_header_with_back_without_username.dart';

class ManageFamilyMemberPage extends GetView<ManageFamilyMemberController> {
  static String PATH = '/manage_family_member_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
              "Manage Family Member",
            ),

            Obx(
                  () => Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    itemCount: controller.familyMemberList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return ItemManageFamilyMember(
                        controller.familyMemberList[index],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}