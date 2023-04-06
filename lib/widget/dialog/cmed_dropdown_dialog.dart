import 'dart:ffi';

import 'package:cmed_user_app_flutter/widget/cmed_dropdown_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../main/masterdata/domain/dto/master_data_dto.dart';
import '../../main/masterdata/view/master_data_list.dart';
import '../../main/profile/presentation/view/alcohol_consumption_input_dialog_view.dart';
import '../../main/profile/presentation/view/smoking_habits_input_dialog_view.dart';
import '../../utils/color_util.dart';
import '../../utils/text_utils.dart';
import '../cmed_white_elevated_button.dart';

class CMEDDropdownDialog {
  static void showSingleDropdownDialog(
    String titleText,
    List<MasterDataDTO> items,
    MasterDataDTO currentItem, {
    Function? onItemSelected,
    String? labelText,
  }) {
    MasterDataDTO? selectedItem = currentItem;
    Get.defaultDialog(
        radius: 4,
        backgroundColor: Colors.grey.shade100,
        title: titleText,
        titlePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
        content: Container(
          color: CMEDColor.whiteColor,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 8.0,
                ),
                Visibility(
                    visible: labelText != null,
                    child: Text(
                      labelText ?? '',
                      style: CMEDTextUtils.inputTextLabelStyle,
                    )),
                CMEDDropdownWidget(
                  items,
                  dropdownTitle: selectedItem.labelEn,
                  onItemSelected: (data) {
                    selectedItem = data;
                  },
                ),
                const SizedBox(
                  height: 16.0,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
                  child: Row(
                    children: [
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
                          () => {Get.back()},
                          buttonTextColor: CMEDColor.colorRed,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 12.0,
                ),
              ],
            ),
          ),
        ));
  }

  static void showDropdownListDialog(
    String titleText,
    List<MasterDataDTO> items,
    MasterDataDTO currentItem, {
    Function? onItemSelected,
    String? labelText,
    bool sorting = true,
  }) {
    if(items.isNotEmpty && sorting){
      items.sort((a, b) => (a.labelEn??'').compareTo((b.labelEn ??'')));
    }
    MasterDataDTO? selectedItem = currentItem;
    int? selectedItemId = selectedItem.value;
    Get.defaultDialog(
        radius: 4,
        backgroundColor: Colors.grey.shade100,
        title: titleText,
        titlePadding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        titleStyle: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700),
        content: Container(
          height: items.length < 5 ? 220 : 300,
          width: Get.width,
          color: CMEDColor.whiteColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(
                height: 8.0,
              ),
              Visibility(
                  visible: labelText != null,
                  child: Text(
                    labelText ?? '',
                    style: CMEDTextUtils.inputTextLabelStyle,
                  )),
              Expanded(
                child: MasterDataList(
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
                          for(MasterDataDTO m in items){
                            m.isSelected= m.value == selectedItemId,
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


  static void showSmokingHabitsDropdownListDialog() {
    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade100,
          insetPadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 8.0),
          content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('label_smoking_habits'.tr, textAlign: TextAlign.center, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ],
                ),
                Flexible(
                  child: SmokingHabitsInputDialogView(),
                ),
              ]
          ),
        );
      },
    );
  }


  static void showAlcoholConsumptionDropdownListDialog() {
    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey.shade100,
          insetPadding: const EdgeInsets.all(16),
          contentPadding: const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 8.0),
          content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('label_alcohol_consumption'.tr, textAlign: TextAlign.center, style: const TextStyle(color: CMEDColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ],
                ),
                Flexible(
                  child: AlcoholConsumptionInputDialogView(),
                ),
              ]
          ),
        );
      },
    );
  }
}
