import 'package:cmed_user_app_flutter/main/profile/presentation/view/lifestyle_profile_page.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/view/medical_profile_page.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/view/personal_profile_page.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../widget/cmed_header_with_back_without_username.dart';
import '../controller/profile_tab_controller.dart';


class ProfileTabHolderPage extends GetView<ProfileTabController> {
  static String PATH = '/profile_tab_holder_page';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
              'label_user_profile'.tr,
            ),
            const SizedBox(
              height: 8,
            ),
            Expanded(child: _getTabBarWidget()),
          ],
        ),
      ),
    );
  }

  Widget _getTabBarWidget() {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0.0),
          child: Card(
            elevation: 3,
            shadowColor: CMEDColor.primaryColor,
            child: TabBar(
              controller: controller.tabController,
              labelColor: CMEDColor.primaryColor,
              unselectedLabelColor: CMEDColor.primaryColorWithFiftyPercentOpacity,
              indicatorColor: CMEDColor.primaryColor,
              indicatorWeight: 3.0,
              isScrollable: false,
              indicatorPadding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
              labelStyle:
                  const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
              tabs:  [
                Tab(
                  text: 'label_personal'.tr,
                ),
                Tab(
                  text: 'label_medical'.tr,
                ),
                Tab(
                  text: 'label_life_style'.tr,
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: controller.tabController,
          children:  [
            PersonalProfilePage(),
            MedicalProfilePage(),
            LifeStyleProfilePage(),
          ],
        ),
      ),
    );
  }
}
