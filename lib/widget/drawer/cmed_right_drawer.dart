import 'package:cached_network_image/cached_network_image.dart';
import 'package:cmed_user_app_flutter/main/auth/login/bindings/login_binding.dart';
import 'package:cmed_user_app_flutter/main/auth/login/presentation/view/login_page.dart';
import 'package:cmed_user_app_flutter/main/contact/presentation/view/contact_cmed_page.dart';
import 'package:cmed_user_app_flutter/main/faq/presentation/view/faq_list.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/view/personal_profile_page.dart';
import 'package:cmed_user_app_flutter/main/settings/presentation/view/settings.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../base/base_stateless_widget.dart';
import '../../main/home/presentation/controller/home_controller.dart';
import '../../main/notification/presentation/view/notification_list.dart';
import '../../prefkey/pref_key.dart';
import '../../utils/url_utils.dart';
import '../dialog/cmed_dialog.dart';
import 'drawer_menu_item.dart';

class CMEDRightDrawer extends BaseStatelessWidget {
  HomeController controller;

  CMEDRightDrawer(this.controller,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        backgroundColor: const Color(0x4DFFFFFF).withOpacity(0.85),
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
                    children: [
                      const SizedBox(
                        height: 8,
                      ),
                       Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
                          child: CachedNetworkImage(
                            imageUrl:  getSelectedDTO()?.loggedUserProfile?.getProfilePhotoUrl() ?? '',
                            imageBuilder: (context, imageProvider) => Container(
                              width: Utils.DEFAULT_PROFILE_IMAGE_SIZE,
                              height: Utils.DEFAULT_PROFILE_IMAGE_SIZE,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey.shade100,
                                image: DecorationImage(
                                    image: imageProvider, fit: BoxFit.cover),
                              ),
                            ),
                            placeholder: (context, url) => SvgPicture.asset("assets/images/default_user.svg"),
                            errorWidget: (context, url, error) => SvgPicture.asset("assets/images/default_user.svg"),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          // this will be profile page
                          Get.toNamed(
                            PersonalProfilePage.PATH,
                          );
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 24.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    getSelectedDTO()?.getFullName() ?? '',
                                    style: const TextStyle(
                                        fontSize: 14,
                                        color: CMEDColor.primaryColor,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    'label_view_and_edit_profile'.tr,
                                    style: const TextStyle(
                                        fontSize: 10,
                                        color: CMEDColor.primaryColor,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ],
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.only(right: 16.0),
                              child: Icon(
                                Icons.arrow_forward_ios_outlined,
                                color: CMEDColor.primaryColor,
                                size: 12,
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                    ],
                  )),
              const SizedBox(
                height: 4,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text(
                  'label_menu'.tr,
                  style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                      color: CMEDColor.primaryColor),
                ),
              ),
              DrawerMenuItem(
                'label_notification'.tr,
                "assets/images/drawer/ic_notification.svg",
                onClickAction: () => {
                  Get.toNamed(
                    NotificationList.PATH,
                  )
                },
                notificationCount: controller.notificationCount.value,
              ),
              DrawerMenuItem(
                'label_faq'.tr,
                "assets/images/drawer/ic_faq.svg",
                onClickAction: () => {
                  Get.toNamed(
                    FaqList.PATH,
                  )
                },
              ),
              DrawerMenuItem(
                'contact_cmed'.tr,
                "assets/images/drawer/ic_contact_cmed.svg",
                onClickAction: () => {
                  Get.toNamed(
                    ContactCMEDPage.PATH,
                  )
                },
              ),
              DrawerMenuItem(
                'about_cmed'.tr,
                "assets/images/drawer/ic_about_cmed.svg",
                onClickAction: () => {
                  UrlUtils.launchURL(UrlUtils.CMED_WEB_SITE_URL),
                },
              ),
              // DrawerMenuItem(
              //   '',
              //   "assets/images/drawer/ic_language.svg",
              //   isLanguageItem: true,
              //   isEnglishLanguage: false,
              //   onClickAction: () => {},
              // ),
              DrawerMenuItem(
                'label_settings'.tr,
                "assets/images/drawer/ic_settings.svg",
                onClickAction: () => {
                  Get.toNamed(
                    Settings.PATH,
                  )
                },
              ),
              DrawerMenuItem(
                'label_logout'.tr,
                "assets/images/drawer/ic_logout.svg",
                onClickAction: () => {
                  CMEDDialogs.showDoubleButtonDialog(
                      'Are you sure you want to logout?',
                      onPositiveButtonClick: () => {
                            logout(GetStorage()),
                          })
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  logout(GetStorage? getStorage) async{
    // getStorage?.write(PrefKey.keyIsLoggedIn, false);
    // getStorage?.write(PrefKey.keyAccessToken, '');
    // getStorage?.write(PrefKey.keyRefreshToken, '');
    // getStorage?.remove(PrefKey.keyLoggedUserDTO);
    // getStorage?.remove(PrefKey.keySelectedUserDTO);
   await getStorage?.erase();
    // getStorage.write(PrefKey.keyLoggedUserDTO, null);
    // getStorage.write(PrefKey.keySelectedUserDTO, null);
    Future.delayed(Duration.zero, () async {
      Get.off(LoginPage(), binding: LoginBinding());
    });
  }
}
