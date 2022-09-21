import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../basepaginationcontroller/base_pagination_controller.dart';
import '../../../../utils/date_utils.dart';
import '../../../fileloader/data/image_upload_download_repository.dart';
import '../../../fileloader/domain/lab_report_prescriptionn_upload_request_dto.dart';

class LabReportListController extends BasePaginationController {
  var labReportList = <LabReportDTO>[].obs;
  var labReportListForPagination =<LabReportDTO>[].obs;
  var isUploading = false.obs;
  var uploadingPercent = 0.0.obs;
  final IBaseRepository repository;
  LabReportDTO? labReportDTO;
  late int pageNo= 0;

  ImageUploadDownloadRepository? uploadDownloadRepository;

  DateTime fromDate = CustomDateUtils.getThisMonthsFirstDate();
  DateTime toDate = DateTime.now();

  LabReportListController({required this.repository, this.uploadDownloadRepository});

  @override
  void onInit() {
    super.onInit();
    getLabReports(fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch);
  }

  getLabReports({fromDate, toDate}) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository
        .receiveData(AllUrl.getLabReportListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, LAB_REPORT, fromDate: fromDate, toDate: toDate))
        .then((value) {
      isLoading.value = false;
      labReportList.clear();
      labReportList.value = value;
    });
  }

  @override
  scrollListener() {
    if (isLoadMore()) {
      pageNo = pageNo +1;
      repository.receiveData(AllUrl.getLabReportListUrl(selectedUserDTO.value.loggedUserProfile?.userId ?? 0, pageNo, ApiConstant.PAGE_SIZE, LAB_REPORT, fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch))
          .then((value) {
        labReportListForPagination.clear();
        labReportListForPagination.value = value;
        labReportList.addAll(labReportListForPagination.value);
        debugPrint("value:$value");

      });

    }
  }

  void uploadFile(LabReportPrescriptionUploadRequestDTO data) {
    if (isUploading.value) return;
    isUploading.value = true;
    uploadingPercent.value = 0.0;
    String url = AllUrl.uploadLabReportUrl(selectedUserDTO.value.loggedUserProfile?.userId, name:  Uri.encodeQueryComponent(data.getName()!), reportDate: data.reportDate, reportName: Uri.encodeQueryComponent(data.reportName??""), labName:  Uri.encodeQueryComponent(data.labName??''));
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
          List<LabReportDTO> list = [];
          list.add(response);
          list.addAll(labReportList);
          labReportList.value = list;
        } catch (e) {
          CMEDToastUtils.showErrorToast('message_upload_fail'.tr);
          debugPrint("e:$e");
        }
      }else {
        CMEDToastUtils.showErrorToast('message_upload_fail'.tr);
      }
      isUploading.value = false;
    });
  }
}
