import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:cmed_user_app_flutter/widget/cmed_dropdown_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'cmed_company_selection_bottom_sheet.dart';
import 'cmed_sort_option_bottom_sheet.dart';
import 'family_member_list_bottom_sheet.dart';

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

  static void openCompanySelectionBottomSheet(Function function,List<DropdownItem> items) {
    Get.bottomSheet(CMEDCompanySelectionBottomSheets(items,function),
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
  static void openFamilyMemberListBottomSheet({Function? addNewMemberAction,Function? manageFamilyMemberAction,List<FamilyMember>? items, Function? onItemSelect}) {
    Get.bottomSheet( FamilyMemberListBottomSheet(familyMemberList: items,manageFamilyMemberAction: manageFamilyMemberAction,addNewMemberAction: addNewMemberAction,onItemSelect: onItemSelect),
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

}
