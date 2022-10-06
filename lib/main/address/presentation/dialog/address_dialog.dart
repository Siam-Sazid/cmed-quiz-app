import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/division_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/union_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';
import 'package:cmed_user_app_flutter/main/address/presentation/view/division_list.dart';
import 'package:cmed_user_app_flutter/main/address/presentation/view/union_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/color_util.dart';
import '../../../../widget/cmed_white_elevated_button.dart';
import '../view/district_list.dart';
import '../view/thana_list.dart';

class AddressDialogs {
  static void showDivisionDropdownListDialog(
    List<Division> items,
    Division currentItem, {
    Function? onItemSelected,
  }) {
    items.sort((a, b) => (a.nameEn??'').compareTo((b.nameEn ??'')));
    Division? selectedItem = currentItem;
    int? selectedItemId = selectedItem.id;
    Get.defaultDialog(
        radius: 4,
        backgroundColor: Colors.grey.shade100,
        title: 'label_division'.tr,
        titlePadding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
        content: Container(
          height: items.length < 5 ? 200 : 300,
          width: Get.width,
          color: CMEDColor.whiteColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 8.0,
              ),
              Expanded(
                child: DivisionList(
                  items,
                  onItemSelected: (data) {
                    selectedItem = data;
                  },
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 4.0),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 4.0,
                    ),
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_save'.tr,
                        () => {if (onItemSelected != null) onItemSelected(selectedItem), Get.back()},
                      ),
                    ),
                    const SizedBox(
                      width: 12.0,
                    ),
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_cancel'.tr,
                        () => {
                          selectedItem?.isSelected = false,
                          for(Division m in items){
                            m.isSelected = m.id == selectedItemId,
                          },
                          Get.back()
                        },
                        buttonTextColor: CMEDColor.colorRed,
                      ),
                    ),
                    const SizedBox(
                      width: 4.0,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
            ],
          ),
        ));
  }

  static void showDistrictDropdownListDialog(
    List<District> items,
    District currentItem, {
    Function? onItemSelected,
  }) {
    items.sort((a, b) => (a.nameEn??'').compareTo((b.nameEn ??'')));
    District? selectedItem = currentItem;
    int? selectedItemId = selectedItem.id;
    Get.defaultDialog(
        radius: 4,
        backgroundColor: Colors.grey.shade100,
        title: 'label_district'.tr,
        titlePadding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
        content: Container(
          height: items.length < 5 ? 200 : 300,
          width: Get.width,
          color: CMEDColor.whiteColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 8.0,
              ),
              Expanded(
                child: DistrictList(
                  items,
                  onItemSelected: (data) {
                    selectedItem = data;
                  },
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 4.0),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 4.0,
                    ),
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_save'.tr,
                        () => {if (onItemSelected != null) onItemSelected(selectedItem), Get.back()},
                      ),
                    ),
                    const SizedBox(
                      width: 12.0,
                    ),
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_cancel'.tr,
                        () => {
                          selectedItem?.isSelected = false,
                          for(District m in items){
                            m.isSelected = m.id == selectedItemId,
                          },
                          Get.back()
                        },
                        buttonTextColor: CMEDColor.colorRed,
                      ),
                    ),
                    const SizedBox(
                      width: 4.0,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
            ],
          ),
        ));
  }

  static void showThanaDropdownListDialog(
    List<Upazila> items,
    Upazila currentItem, {
    Function? onItemSelected,
  }) {
    items.sort((a, b) => (a.nameEn??'').compareTo((b.nameEn ??'')));
    Upazila? selectedItem = currentItem;
    int? selectedItemId = selectedItem.id;
    Get.defaultDialog(
        radius: 4,
        backgroundColor: Colors.grey.shade100,
        title: 'label_upazila_thana'.tr,
        titlePadding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
        content: Container(
          height: items.length < 5 ? 200 : 300,
          width: Get.width,
          color: CMEDColor.whiteColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 8.0,
              ),
              Expanded(
                child: ThanaList(
                  items,
                  onItemSelected: (data) {
                    selectedItem = data;
                  },
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 4.0),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 4.0,
                    ),
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_save'.tr,
                        () => {if (onItemSelected != null) onItemSelected(selectedItem), Get.back()},
                      ),
                    ),
                    const SizedBox(
                      width: 12.0,
                    ),
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_cancel'.tr,
                        () => {
                          selectedItem?.isSelected = false,
                          for(Upazila m in items){
                            m.isSelected = m.id == selectedItemId,
                          },
                          Get.back()

                        },
                        buttonTextColor: CMEDColor.colorRed,
                      ),
                    ),
                    const SizedBox(
                      width: 4.0,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
            ],
          ),
        ));
  }

  static void showUnionDropdownListDialog(
    List<Union> items,
    Union currentItem, {
    Function? onItemSelected,
  }) {
    items.sort((a, b) => (a.nameEn??'').compareTo((b.nameEn ??'')));
    Union? selectedItem = currentItem;
    int? selectedItemId = selectedItem.id;
    Get.defaultDialog(
        radius: 4,
        backgroundColor: Colors.grey.shade100,
        title: 'label_union_ward'.tr,
        titlePadding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
        content: Container(
          height: items.length < 5 ? 200 : 300,
          width: Get.width,
          color: CMEDColor.whiteColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 8.0,
              ),
              Expanded(
                child: UnionList(
                  items,
                  onItemSelected: (data) {
                    selectedItem = data;
                  },
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 4.0),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 4.0,
                    ),
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_save'.tr,
                        () => {if (onItemSelected != null) onItemSelected(selectedItem), Get.back()},
                      ),
                    ),
                    const SizedBox(
                      width: 12.0,
                    ),
                    Expanded(
                      child: CMEDWhiteElevatedButton(
                        'label_cancel'.tr,
                        () => {
                          selectedItem?.isSelected = false,
                          for(Union m in items){
                            m.isSelected = m.id == selectedItemId,
                          },
                          Get.back()
                        },
                        buttonTextColor: CMEDColor.colorRed,
                      ),
                    ),
                    const SizedBox(
                      width: 4.0,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
            ],
          ),
        ));
  }
}
