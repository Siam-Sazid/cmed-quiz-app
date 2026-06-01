import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:get/get.dart';

abstract class PrescriptionAndLabReportBaseDto {

  int? createdAt;
  int getItemType();

  static const VIEW_TYPE_LAB_REPORT = 0;
  static const VIEW_TYPE_PRESCRIPTION = 1;

  getReferralId(item) {
    // if(getItemType() == VIEW_TYPE_PRESCRIPTION) {
    //   return (item as PrescriptionDTO).referTo ?? 'N/A';
    // } else {
    //   return (item as LabReportDTO).referralId ?? 'N/A';
    // }
  }

  getPrescriptionId(item) {
    // if(getItemType() == VIEW_TYPE_PRESCRIPTION) {
    //   return (item as PrescriptionDTO).id ?? 'N/A';
    // } else {
    //   return (item as LabReportDTO).id ?? 'N/A';
    // }
  }

  getDoctorName(item) {
    // if(getItemType() == VIEW_TYPE_PRESCRIPTION) {
    //   return (item as PrescriptionDTO).doctorName ?? 'N/A';
    // } else {
    //   return (item as LabReportDTO).doctorName ?? 'N/A';
    // }
  }

  getPrescribedDate(item) {
    // if(getItemType() == VIEW_TYPE_PRESCRIPTION) {
    //   return "${'label_prescribed'.tr}: ${CustomDateUtils.format((item as PrescriptionDTO).createdAt)}";
    // } else {
    //   return "${'label_uploaded'.tr}: ${CustomDateUtils.format((item as LabReportDTO).createdAt)}";
    // }
  }
}
