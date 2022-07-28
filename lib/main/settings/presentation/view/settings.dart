import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../widget/cmed_dropdown_view.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/forgot-password/presentation/view/forgot_password_page.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../../../healthrecord/presentation/view/item_health_record_home.dart';
import '../../../healthrecord/presentation/view/prescription_list.dart';
import '../controller/settings_controller.dart';
import 'delete_account.dart';

class Settings extends GetView<SettingsController> {
  static String PATH = '/settings';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBack(
              'label_settings'.tr,
              UserDTO(),
              onClickAction: () => {
                debugPrint("Family member  from  Settings"),
              },
            ),
            const SizedBox(
              height: 8,
            ),
            Expanded(
              child: ListView(
                children: [
                  ItemHealthRecordHome(
                    'label_change_company'.tr,
                    "assets/images/settings/ic_change_company.svg",
                    subTitle: 'label_change_company_for_telemedicine'.tr,
                    onClickAction: () => {
                      debugPrint("ItemMyPrescription click"),
                      CMEDBottomSheetNavigator
                          .openCompanySelectionBottomSheet(
                              () => {}, [
                        DropdownItem('CMED Health Limited'),
                        DropdownItem('CMED Events'),
                      ])
                    },
                  ),
                  ItemHealthRecordHome(
                    'label_change_password'.tr,
                    "assets/images/settings/ic_change_password.svg",
                    subTitle: 'label_change_your_current_password_with_new_one'.tr,
                    onClickAction: () => {
                      debugPrint("ItemMyPrescription click"),
                      Get.toNamed(
                        ForgotPasswordPage.PATH,
                      )
                    },
                  ),
                  ItemHealthRecordHome(
                    'label_privacy_policy'.tr,
                    "assets/images/settings/ic_privacy_policy.svg",
                    subTitle: 'label_agree_to_the_terms_and_conditions'.tr,
                    onClickAction: () => {
                      debugPrint("ItemMyPrescription click"),
                      Get.toNamed(
                        PrescriptionList.PATH,
                      )
                    },
                  ),
                  // ItemHealthRecordHome(
                  //   'label_notification_settings'.tr,
                  //   "assets/images/settings/ic_notifications.svg",
                  //   subTitle: 'label_change_your_notification_settings'.tr,
                  //   onClickAction: () => {
                  //     debugPrint("ItemMyPrescription click"),
                  //     Get.toNamed(
                  //       PrescriptionList.PATH,
                  //     )
                  //   },
                  // ),
                  ItemHealthRecordHome(
                    'label_delete_account'.tr,
                    "assets/images/settings/ic_delete_account.svg",
                    subTitle: 'label_delete_your_account_permanently'.tr,
                    onClickAction: () => {
                      debugPrint("ItemMyPrescription click"),
                      Get.toNamed(
                        DeleteAccount.PATH,
                      )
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
