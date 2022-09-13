import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_base_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_and%20_lab_report_base_dto.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:cmed_user_app_flutter/utils/date_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../utils/toast_utils.dart';
import '../../../fileloader/data/image_upload_download_repository.dart';
import '../../../fileloader/domain/lab_report_prescriptionn_upload_request_dto.dart';
import '../../domain/dto/lab_report_dto.dart';

class PrescriptionListController extends IBaseController {
  var prescriptionList = <PrescriptionAndLabReportBaseDto>[].obs;
  var isUploading = false.obs;
  var uploadingPercent = 0.0.obs;
  final IPrescriptionBaseRepository repository;
  ImageUploadDownloadRepository? uploadDownloadRepository;

  DateTime fromDate = CustomDateUtils.getThisMonthsFirstDate();
  DateTime toDate = DateTime.now();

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
    // repository.receiveData(AllUrl.getPrescriptionListUrl(selectedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, fromDate: fromDate, toDate: toDate))
    //     .then((value) {
    //   debugPrint("value:$value");
    //   isLoading.value = false;
    //   if (value != null) {
    //     prescriptionList.clear();
    //     prescriptionList.value = value;
    //   }
    // });

    repository.receivePrescriptionAndLabReports(AllUrl.getPrescriptionListUrl(selectedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, fromDate: fromDate, toDate: toDate), AllUrl.getLabReportListUrl(selectedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, PRESCRIPTION, fromDate: fromDate, toDate: toDate)).then((value){
      debugPrint("value:$value");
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

  void uploadFile(LabReportPrescriptionUploadRequestDTO data) {
    if (isUploading.value) return;
    isUploading.value = true;
    uploadingPercent.value = 0.0;
    uploadDownloadRepository?.uploadWithProgress(
        AllUrl.uploadPrescriptionUrl(selectedUserDTO?.loggedUserProfile?.userId,
            name: data.getName(),
            prescriptionDate: data.prescriptionDate,
            doctorName: data.doctorName),
        data.getFormData(), progress: (percent) {
      uploadingPercent.value = percent;
      debugPrint("percent:$percent");
    }).then((value) {
      debugPrint("value: $value");
      if (value != null) {
        try {
          LabReportDTO response = LabReportDTO.fromJson(value);
          prescriptionList.addAll([response]);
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
