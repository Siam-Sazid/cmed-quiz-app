import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/union_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';
import 'package:cmed_user_app_flutter/main/address/presentation/controller/address_details_controller.dart';
import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../prefkey/pref_key.dart';
import '../../../../utils/color_util.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_dropdown_item_view.dart';
import '../../../../widget/cmed_header_with_back_without_username.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../../../sidemenu/menu_dashboard_page.dart';
import '../dialog/address_dialog.dart';

class AddressDetailsPage extends GetView<AddressDetailsController> {
  static String PATH = '/address_details_page';

  AddressDetailsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CMEDHeaderWithBackWithOutUserName(
              'label_address'.tr,
              onClickAction: () => {},
            ),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: Form(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 16,
                        ),
                        Text(
                          'label_division'.tr,
                          style:
                              CMEDTextUtils.inputTextLabelStyleForProfileTitle,
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Obx(
                          () => CMEDDropdownItemView(
                              (getStorage.read(PrefKey
                                              .keyIsEnglishLanguageSelected) ??
                                          true
                                      ? controller.division.value.nameEn
                                      : controller.division.value.nameBn) ??
                                  'label_select'.tr, () {
                            AddressDialogs.showDivisionDropdownListDialog(
                                controller.divisionList,
                                controller.division.value,
                                onItemSelected: (data) {
                              controller.division.value = data;
                              controller.district.value = District();
                              controller.thana.value = Upazila();
                              controller.union.value = Union();
                              controller.getDistrictByDivision();
                            });
                          }),
                        ),
                        Obx(
                          () => Visibility(
                            visible: controller.division.value.id != null,
                            child: Obx(
                              () => Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Text(
                                    'label_district'.tr,
                                    style: CMEDTextUtils
                                        .inputTextLabelStyleForProfileTitle,
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  CMEDDropdownItemView(
                                      (getStorage.read(PrefKey
                                                      .keyIsEnglishLanguageSelected) ??
                                                  true
                                              ? controller.district.value.nameEn
                                              : controller
                                                  .district.value.nameBn) ??
                                          'label_select'.tr, () {
                                    AddressDialogs
                                        .showDistrictDropdownListDialog(
                                            controller.districtList,
                                            controller.district.value,
                                            onItemSelected: (data) {
                                      controller.district.value = data;
                                      controller.thana.value = Upazila();
                                      controller.union.value = Union();
                                      controller.getThanaByDistrict();
                                    });
                                  }),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Obx(
                          () => Visibility(
                            visible: controller.district.value.id != null,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  'label_upazila'.tr,
                                  style: CMEDTextUtils
                                      .inputTextLabelStyleForProfileTitle,
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                CMEDDropdownItemView(
                                    (getStorage.read(PrefKey
                                                    .keyIsEnglishLanguageSelected) ??
                                                true
                                            ? controller.thana.value.nameEn
                                            : controller.thana.value.nameBn) ??
                                        'label_select'.tr, () {
                                  AddressDialogs.showThanaDropdownListDialog(
                                      controller.upazilaList,
                                      controller.thana.value,
                                      onItemSelected: (data) {
                                    controller.thana.value = data;
                                    controller.union.value = Union();
                                    controller.getUnionByThana();
                                  });
                                }),
                              ],
                            ),
                          ),
                        ),
                        Obx(
                          () => Visibility(
                            visible: controller.thana.value.id != null,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  'label_union_ward'.tr,
                                  style: CMEDTextUtils
                                      .inputTextLabelStyleForProfileTitle,
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                CMEDDropdownItemView(
                                    (getStorage.read(PrefKey
                                                    .keyIsEnglishLanguageSelected) ??
                                                true
                                            ? controller.union.value.nameEn
                                            : controller.union.value.nameBn) ??
                                        'label_select'.tr, () {
                                  AddressDialogs.showUnionDropdownListDialog(
                                      controller.unionList,
                                      controller.union.value,
                                      onItemSelected: (data) {
                                    controller.union.value = data;
                                  });
                                }),
                              ],
                            ),
                          ),
                        ),
                        Obx(
                          () => Visibility(
                            visible: controller.union.value.id != null,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  'label_details'.tr,
                                  style: CMEDTextUtils
                                      .inputTextLabelStyleForProfileTitle,
                                ),
                                CMEDTextField(
                                  controller.address.value.address ??
                                      'label_details'.tr,
                                  textEditingController:
                                      controller.detailsAddressController,
                                  inputFormatters: [
                                    LengthLimitingTextInputFormatter(100)
                                  ],
                                  onSaved: (value) {},
                                  onValidator: (value) {},
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Obx(
              () => Visibility(
                visible: controller.union.value.id != null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 8.0, horizontal: 32.0),
                  child: Stack(
                    children: [
                      Obx(
                        () => Row(
                          children: [
                            Expanded(
                              child: CMEDWhiteElevatedButton(
                                controller.address.value.id != null
                                    ? 'label_update'.tr
                                    : 'label_save'.tr,
                                () => {
                                  if (controller.address.value.id != null)
                                    controller.updateAddress()
                                  else
                                    controller.addAddress()
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      Obx(
                        () => Visibility(
                            visible: controller.isLoading.value,
                            child: const Center(
                                child: CircularProgressIndicator(color: CMEDColor.colorGreen,))),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 16.0,
            ),
          ],
        ),
      ),
    );
  }
}
