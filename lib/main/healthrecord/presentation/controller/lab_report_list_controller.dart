import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../utils/date_utils.dart';
import '../../../fileloader/data/image_upload_download_repository.dart';

class LabReportListController extends IBaseController {
  var labReportList = [].obs;
  final IBaseRepository repository;
  LabReportDTO? labReportDTO;

  ImageUploadDownloadRepository? uploadDownloadRepository;

  DateTime fromDate = CustomDateUtils.getThisMonthsFirstDate();
  DateTime toDate = DateTime.now();

  LabReportListController({required this.repository,this.uploadDownloadRepository});

  @override
  void onInit() {
    super.onInit();
    getLabReports(fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch);
  }

  getLabReports({fromDate, toDate}) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getLabReportListUrl(selectedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, fromDate: fromDate, toDate: toDate)).then((value) {
      isLoading.value = false;
      labReportList.clear();
      labReportList.value = value;
      debugPrint(value);
    });
  }

}