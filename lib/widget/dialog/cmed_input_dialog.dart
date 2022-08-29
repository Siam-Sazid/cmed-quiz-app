import 'package:cmed_user_app_flutter/widget/cmed_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/color_util.dart';

import '../../utils/text_utils.dart';
import '../cmed_white_elevated_button.dart';

class CMEDInputDialogs {
  static void showSingleInputDialog(String titleText,
      {String? onClickButton, String? inputLabelText, TextEditingController? textEditingController}) {
    Get.defaultDialog(
      radius: 4,
        backgroundColor:Colors.grey.shade100,
        title: titleText,
        titlePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        titleStyle:  const TextStyle(
            color: CMEDColor.primaryColor,
            fontSize: 14,
            fontWeight: FontWeight.w700),
        content: Container(
          color: CMEDColor.whiteColor,
          width: 320.0,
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
                    visible: inputLabelText != null,
                    child: Text(
                      inputLabelText ?? '',
                      style: CMEDTextUtils.inputTextLabelStyle,
                    )),
                CMEDTextField("",textEditingController:textEditingController ,),
                const SizedBox(
                  height: 12.0,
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
                            if (onClickButton != null){onClickButton,},
                            Get.back()
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 2.0,
                ),
              ],
            ),
          ),
        ));
  }

  static void showSingleButtonDialog() {}
}
