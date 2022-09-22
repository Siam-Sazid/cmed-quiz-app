import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_base_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_and%20_lab_report_base_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../basepaginationcontroller/base_pagination_controller.dart';
import '../../../../utils/toast_utils.dart';
import '../../../fileloader/data/image_upload_download_repository.dart';
import '../../../fileloader/domain/lab_report_prescriptionn_upload_request_dto.dart';
import '../../domain/dto/lab_report_dto.dart';

class PrescriptionListController extends BasePaginationController {
  var prescriptionList = <PrescriptionAndLabReportBaseDto>[].obs;
  var prescriptionListForPagination = <PrescriptionAndLabReportBaseDto>[].obs;
  var isUploading = false.obs;
  var uploadingPercent = 0.0.obs;
  final IPrescriptionBaseRepository repository;
  ImageUploadDownloadRepository? uploadDownloadRepository;

  DateTime fromDate = CustomDateUtils.getThisMonthsFirstDate();
  DateTime toDate = DateTime.now();

  late int pageNo= 0;

  PrescriptionListController(
      {required this.repository, this.uploadDownloadRepository});

  @override
  void onInit() {
    super.onInit();
    getPrescriptions(
        fromDate: fromDate.millisecondsSinceEpoch,
        toDate: toDate.millisecondsSinceEpoch);
  }

  getPrescriptions({fromDate, toDate}) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receivePrescriptionAndLabReports(AllUrl.getPrescriptionListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, fromDate: fromDate, toDate: toDate), AllUrl.getLabReportListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, PRESCRIPTION, fromDate: fromDate, toDate: toDate)).then((value){
      debugPrint("value:$value");
      isLoading.value = false;
      if (value != null) {
        prescriptionList.clear();
        var list = (value as List<PrescriptionAndLabReportBaseDto>);
        list.sort((a, b) => DateTime.fromMillisecondsSinceEpoch(a.createdAt ?? -1).compareTo(DateTime.fromMillisecondsSinceEpoch(b.createdAt ?? -1)));
        prescriptionList.value = list.reversed.toList();
      }
    });
  }

  @override
  scrollListener() {
   if(isLoadMore()){
     pageNo = pageNo +1;
     repository.receivePrescriptionAndLabReports(AllUrl.getPrescriptionListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0,pageNo, ApiConstant.PAGE_SIZE,
         fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch),
         AllUrl.getLabReportListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, pageNo, ApiConstant.PAGE_SIZE,
             PRESCRIPTION, fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch)).then((value){
       debugPrint("value:$value");
       if (value != null) {
         prescriptionListForPagination.clear();
         var list = (value as List<PrescriptionAndLabReportBaseDto>);
         list.sort((a, b) => DateTime.fromMillisecondsSinceEpoch(a.createdAt ?? -1).compareTo(DateTime.fromMillisecondsSinceEpoch(b.createdAt ?? -1)));
         prescriptionListForPagination.value = list.reversed.toList();
         prescriptionList.addAll(prescriptionListForPagination);
       }
     });
   }
  }


  void uploadFile(LabReportPrescriptionUploadRequestDTO data) {
    if (isUploading.value) return;
    isUploading.value = true;
    uploadingPercent.value = 0.0;
    String url = AllUrl.uploadPrescriptionUrl(selectedUserDTO.value.loggedUserProfile?.userId, name:  Uri.encodeQueryComponent(data.getName()!), prescriptionDate: data.prescriptionDate, doctorName: Uri.encodeQueryComponent(data.doctorName??""));

    uploadDownloadRepository?.uploadWithProgress(
        url,
        data.getFormData(), progress: (percent) {
      uploadingPercent.value = percent;
      debugPrint("percent:$percent");
    }).then((value) {
      debugPrint("value: $value");
      if (value != null) {
        try {
          LabReportDTO response = LabReportDTO.fromJson(value);
          var tempList = <PrescriptionAndLabReportBaseDto>[response] + prescriptionList.value;
          prescriptionList.clear();
          prescriptionList.addAll(tempList);
        } catch (e) {
          CMEDToastUtils.showErrorToast('message_upload_fail'.tr);
          debugPrint("e:$e");
        }
      } else {
        CMEDToastUtils.showErrorToast('message_upload_fail'.tr);
      }
      isUploading.value = false;
    });
  }
}
