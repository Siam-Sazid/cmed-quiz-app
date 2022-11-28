import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/doctor_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:cmed_user_app_flutter/widget/bottomsheet/lab_report_upload_bottom_sheet.dart';
import 'package:cmed_user_app_flutter/widget/bottomsheet/prescription_upload_bottom_sheet.dart';
import 'package:cmed_user_app_flutter/widget/bottomsheet/search_item_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../main/masterdata/domain/dto/master_data_dto.dart';
import 'cmed_company_selection_bottom_sheet.dart';
import 'cmed_sort_option_bottom_sheet.dart';
import 'family_member_list_bottom_sheet.dart';

class CMEDBottomSheetNavigator {
  static void openSortBottomSheet(Function function,{int? selectedItemPosition}) {
    Get.bottomSheet(CMEDSortOptionBottomSheets(function,selectedItemPosition: selectedItemPosition,),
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

  static void openCompanySelectionBottomSheet(Function function,List<MasterDataDTO> items,{ MasterDataDTO? selectedItem,bool? isHideRemember}) {
    Get.bottomSheet(CMEDCompanySelectionBottomSheets(items,function,selectedItem: selectedItem,isHideRemember: isHideRemember,),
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

  static void openSearchBottomSheet(FacilityDTO items) {
    Get.bottomSheet(SearchItemListBottomSheet(item: items),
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

  static void openLabReportUploadSheet(Function onUploadClick) {
    Get.bottomSheet(LabReportUploadBottomSheet(onUploadClick: onUploadClick,),
      // barrierColor: CMEDColor.colorTransparent,
      // isScrollControlled: true,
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

  static void openPrescriptionUploadSheet(Function onUploadClick, List<DoctorDTO> doctors) {
    Get.bottomSheet(PrescriptionUploadBottomSheet(onUploadClick:onUploadClick, doctors: doctors,),
      // barrierColor: CMEDColor.colorTransparent,
      // isScrollControlled: true,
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
