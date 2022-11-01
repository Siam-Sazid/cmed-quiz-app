import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:cmed_user_app_flutter/widget/cmed_primary_elevated_button.dart';
import 'package:cmed_user_app_flutter/widget/dialog/cmed_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/login/presentation/view/login_page.dart';
import '../controller/settings_controller.dart';

class DeleteAccount extends GetView<SettingsController> {
  static String PATH = '/delete_account';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CMEDColor.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_delete_account'.tr,
              onClickAction: () => {
                debugPrint("Delete account from  settings"),
              },
            ),
            const SizedBox(
              height: 8,
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                          child: Text(
                            'Are you sure? This will permanently delete your CMED account',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                          child: Text(
                            'Once the deletion process begins, you won’t be able to reactive your account or retrieve any data or information.',
                            style: TextStyle(fontWeight: FontWeight.w300),
                          ),
                        ),
                        Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                          child: Text(
                            'You will loose access to everything from your Susastho account, including the following:',
                            style: TextStyle(fontWeight: FontWeight.w300),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20, top: 6),
                          child: Text(
                            '\u2022 Appointments',
                            style: TextStyle(fontWeight: FontWeight.w300),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20, top: 6),
                          child: Text(
                            '\u2022 Test',
                            style: TextStyle(fontWeight: FontWeight.w300),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20, top: 6),
                          child: Text(
                            '\u2022 Consultation and Medical Records',
                            style: TextStyle(fontWeight: FontWeight.w300),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 20, top: 6, bottom: 8),
                          child: Text(
                            '\u2022 Membership',
                            style: TextStyle(fontWeight: FontWeight.w300),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                          child: Text(
                            'Confirm your account deletion request in order to delete your account',
                            style: TextStyle(fontWeight: FontWeight.w300),
                          ),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                    child: Row(
                      children: [
                        Expanded(
                            child: CMEDPrimaryElevatedButton(
                                'label_delete'.tr,
                                buttonBgColor: CMEDColor.colorRed,
                                () => {
                                      CMEDDialogs.showDoubleButtonDialog(
                                          'label_delete_proceed'.tr,
                                          onPositiveButtonClick: () {
                                            delete(controller.getStorage);
                                          })
                                    }))
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }



  delete(GetStorage? getStorage) async {
    getStorage?.write(PrefKey.keyIsLoggedIn, false);
    getStorage?.write(PrefKey.keyAccessToken, '');
    getStorage?.write(PrefKey.keyRefreshToken, '');
    getStorage?.remove(PrefKey.keyLoggedUserDTO);
    getStorage?.remove(PrefKey.keySelectedUserProfileDTO);
    getStorage?.remove(PrefKey.keySelectedUserDTO);
    getStorage?.remove(PrefKey.keyFamilyMemberList);
    getStorage?.remove(PrefKey.keyCompanyList);
    getStorage?.remove(PrefKey.keyFacilityDTO);
    getStorage?.remove(PrefKey.keySavedCompanyDTO);
    getStorage?.remove(PrefKey.keyIsDoNotAskAgain);
    getStorage?.remove(PrefKey.keyIsDarkTheme);
    await getStorage?.erase();
    // getStorage.write(PrefKey.keyLoggedUserDTO, null);
    // getStorage.write(PrefKey.keySelectedUserDTO, null);
    Future.delayed(Duration.zero, () async {
      CMEDDialogs.showSingleButtonDialog('label_delete_info'.tr, cancelable: false, isGoBack: false,
          onButtonClick: () {
            Get.offAllNamed(LoginPage.PATH);
          });
    });
  }
}
