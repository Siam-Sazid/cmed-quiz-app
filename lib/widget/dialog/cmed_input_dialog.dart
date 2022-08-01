import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/color_util.dart';
import '../../utils/text_utils.dart';

import '../cmed_white_elevated_button.dart';

class CMEDInputDialogs {
  static void showDoubleButtonDialog(String titleText,
      {String? positiveButtonText,String? negativeButtonText,Function? onPositiveButtonClick, Function? onNegativeButtonClick,String? nameTitle}) {
    Get.defaultDialog(
        title: titleText,
        titlePadding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        titleStyle: const TextStyle(
            color: CMEDColor.primaryColor,
            fontSize: 14,
            fontWeight: FontWeight.bold
        ),
        content: Container(
          width: 320.0,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                 Text(nameTitle ?? ''),
                CMEDTextField(""),
                const SizedBox(
                  height: 16.0,
                ),
                Padding(
                  padding:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 2.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: CMEDWhiteElevatedButton(
                          'label_save'.tr,
                              () => {

                          },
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

  static void showSingleButtonDialog() {}
}
