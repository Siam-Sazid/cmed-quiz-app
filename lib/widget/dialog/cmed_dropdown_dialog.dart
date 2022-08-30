import 'package:cmed_user_app_flutter/widget/cmed_dropdown_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../main/masterdata/domain/dto/master_data_dto.dart';
import '../../utils/color_util.dart';
import '../../utils/text_utils.dart';
import '../cmed_white_elevated_button.dart';

class CMEDDropdownDialog{
  static void showSingleDropdownDialog(String titleText,List<MasterDataDTO> items,MasterDataDTO currentItem, {Function? onItemSelected, String? labelText,}) {
    MasterDataDTO? selectedItem = currentItem;
    Get.defaultDialog(
        radius: 4,
        backgroundColor: Colors.grey.shade100,
        title: titleText,
        titlePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        titleStyle:  const TextStyle(
            color: CMEDColor.primaryColor,
            fontSize: 14,
            fontWeight: FontWeight.w700),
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

                CMEDDropdownWidget (items,dropdownTitle: selectedItem.labelEn,onItemSelected: (data){
                  selectedItem = data;
                },),

                const SizedBox(
                  height: 16.0,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 0.0, horizontal: 2.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: CMEDWhiteElevatedButton(
                          'label_save'.tr,
                              () => {
                                if(onItemSelected!=null)onItemSelected(selectedItem),
                            Get.back()
                          },
                        ),
                      ),
                      const SizedBox(
                        width: 12.0,
                      ),
                      Expanded(
                        child: CMEDWhiteElevatedButton(
                          'label_cancel'.tr,
                              () => {
                            Get.back()
                          },
                          buttonTextColor:CMEDColor.colorRed,
                        ),
                      ),
                    ],
                  ),
                ),


              ],
            ),
          ),
        ));
  }
}