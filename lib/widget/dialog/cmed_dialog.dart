import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../utils/text_utils.dart';
import '../cmed_primary_elevated_button.dart';

class CMEDDialogs {
  static void showDoubleButtonDialog(String titleText,
      {String? bodyText, String? positiveButtonText, String? negativeButtonText, Function? onPositiveButtonClick, Function? onNegativeButtonClick, String? centerImageUrl, bool? cancelable = true}) {
    Get.defaultDialog(
        title: titleText,
        radius: 0,
        barrierDismissible: cancelable ?? true,
        titlePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
        titleStyle: CMEDTextUtils.alertTitleTextStyle,
        content: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(centerImageUrl ?? ''),
            Visibility(visible: bodyText?.isNotEmpty ?? false, child: Text(bodyText ?? "", textAlign:  TextAlign.center,)),
            const SizedBox(
              height: 16,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: CMEDPrimaryElevatedButton(
                    positiveButtonText ?? 'yes'.tr,
                    () => {
                      Get.back(),
                      if (onPositiveButtonClick != null) onPositiveButtonClick(),
                    },
                    buttonBgColor: Colors.green,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    height: 42,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: CMEDPrimaryElevatedButton(
                    negativeButtonText ?? 'no'.tr,
                    () => {
                      Get.back(),
                      if (onNegativeButtonClick != null) onNegativeButtonClick(),
                    },
                    buttonBgColor: Colors.red,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    height: 42,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
          ],
        ));
  }

  static void showSingleButtonDialog(String titleText, {String? positiveButtonText, String? centerImageUrl, Function? onButtonClick, bool? cancelable = true, bool? isGoBack = true, buttonBgColor = Colors.green}) {
    Get.defaultDialog(
        title: titleText,
        barrierDismissible: cancelable ?? true,
        radius: 0,
        titlePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
        titleStyle: CMEDTextUtils.alertTitleTextStyle,
        content: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(centerImageUrl ?? ''),
            const SizedBox(
              height: 16,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  width: 10,
                ),
                CMEDPrimaryElevatedButton(
                  positiveButtonText ?? 'label_ok'.tr,
                  () => {
                    if(isGoBack ?? true) Get.back(),
                    if (onButtonClick != null) onButtonClick(),
                  },
                  buttonBgColor: buttonBgColor,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  height: 42,
                ),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
          ],
        )
    );
  }
}
