import 'package:cmed_user_app_flutter/main/contact/presentation/view/contact_cmed_details.dart';
import 'package:cmed_user_app_flutter/main/faq/presentation/view/faq_list.dart';
import 'package:cmed_user_app_flutter/main/settings/presentation/view/settings.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../main/notification/presentation/view/notification_list.dart';
import 'drawer_menu_item.dart';

class CMEDRightDrawer extends StatelessWidget {
  CMEDRightDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        backgroundColor: const Color(0x4DFFFFFF).withOpacity(0.9),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  color: CMEDColor.accentBackgroundColor,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                            padding:
                                EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              radius: 28,
                              child: CircleAvatar(
                                radius: 24,
                                backgroundImage:
                                    AssetImage('assets/images/profile_demo.png'),
                              ),
                            )),
                      ),
                      Text('Eram Noor',style: TextStyle(color: CMEDColor.primaryColor,fontWeight: FontWeight.bold),)
                    ],
                  )),
              const SizedBox(
                height: 4,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0,vertical: 8.0),
                child: Text(
                  'Menu',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                      color: CMEDColor.primaryColor),
                ),
              ),
              DrawerMenuItem('Notification', "assets/images/healthrecord/ic_prescription_rx.svg",
                onClickAction: () => {
                  Get.toNamed(
                    NotificationList.PATH,
                  )
                },),

              DrawerMenuItem('FAQ', "assets/images/healthrecord/ic_prescription_rx.svg",
                onClickAction: () => {
                  Get.toNamed(
                    FaqList.PATH,
                  )
                },),

              DrawerMenuItem('Contact CMED', "assets/images/healthrecord/ic_prescription_rx.svg",
                onClickAction: () => {
                  Get.toNamed(
                    ContactCMED.PATH,
                  )
                },),

              DrawerMenuItem('About CMED', "assets/images/healthrecord/ic_prescription_rx.svg",
                onClickAction: () => {

                },),

              DrawerMenuItem('Settings', "assets/images/healthrecord/ic_prescription_rx.svg",
                onClickAction: () => {
                  Get.toNamed(
                    Settings.PATH,
                  )
                },),

              DrawerMenuItem('Logout', "assets/images/healthrecord/ic_prescription_rx.svg",
                onClickAction: () => {
                  Get.toNamed(
                    ContactCMED.PATH,
                  )
                },),

            ],
          ),
        ),
      ),
    );
  }
}
