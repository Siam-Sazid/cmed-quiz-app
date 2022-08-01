import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/text_utils.dart';

import '../cmed_white_elevated_button.dart';

class CMEDInputDialogs {
  static void showDoubleButtonDialog(String titleText,
      {String? positiveButtonText,String? negativeButtonText,Function? onPositiveButtonClick, Function? onNegativeButtonClick,String? centerImageUrl}) {
    Get.defaultDialog(
        title: titleText,
        titlePadding:
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        titleStyle: CMEDTextUtils.alertTitleTextStyle,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Text("data"),
            CMEDTextField(""),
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
        ));
  }

  static void showSingleButtonDialog() {}
}
