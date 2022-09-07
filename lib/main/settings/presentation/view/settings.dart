import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/view/changed_password_page.dart';
import 'package:cmed_user_app_flutter/utils/url_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../prefkey/pref_key.dart';
import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../auth/forgot-password/presentation/view/forgot_password_page.dart';
import '../../../healthrecord/presentation/view/item_health_record_home.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../telemedicine/domain/dto/company_dto.dart';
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
                  Visibility(
                    visible: controller.companyDropdownList.isNotEmpty,
                    child: ItemHealthRecordHome(
                      'label_change_company'.tr,
                      "assets/images/settings/ic_change_company.svg",
                      subTitle: 'label_change_company_for_telemedicine'.tr,
                      onClickAction: () => {
                        debugPrint("ItemMyPrescription click"),
                        CMEDBottomSheetNavigator.openCompanySelectionBottomSheet(
                      (MasterDataDTO? data) {
                        controller.getStorage.write(PrefKey.keySavedCompanyDTO,CompanyDTO(companyName: data?.labelEn,companyUserId: data?.value).toJson());
                      }, controller.companyDropdownList)
                      },
                    ),
                  ),
                  ItemHealthRecordHome(
                    'label_change_password'.tr,
                    "assets/images/settings/ic_change_password.svg",
                    subTitle: 'label_change_your_current_password_with_new_one'.tr,
                    onClickAction: () => {
                      debugPrint("ItemMyPrescription click"),
                      Get.toNamed(
                        ChangedPasswordPage.PATH,
                      )
                    },
                  ),
                  ItemHealthRecordHome(
                    'label_privacy_policy'.tr,
                    "assets/images/settings/ic_privacy_policy.svg",
                    subTitle: 'label_agree_to_the_terms_and_conditions'.tr,
                    onClickAction: () => {
                      UrlUtils.launchURL(UrlUtils.CMED_PRIVACY_POLICY_URL),
                    },
                  ),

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
