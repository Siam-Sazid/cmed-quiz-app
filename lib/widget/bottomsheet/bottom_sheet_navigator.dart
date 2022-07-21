import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'cmed_sort_option_bottom_sheet.dart';

class CMEDBottomSheetNavigator {
  static void openSortBottomSheet(Function function) {
    Get.bottomSheet(CMEDSortOptionBottomSheets(function),
      // barrierColor: CMEDColor.colorTransparent,
      isDismissible: true,
      elevation: 4,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
          side: const BorderSide(
              width: 0,
              color: Colors.transparent
          )
      ),
      enableDrag: true,

    );
  }

  static void openFilteringBottomSheet(Widget widget) {
    Get.bottomSheet(widget,
      // barrierColor: CMEDColor.colorTransparent,
      isDismissible: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
          side: const BorderSide(
              width: 0,
              color: Colors.transparent
          )
      ),
      enableDrag: true,

    );
  }
}
