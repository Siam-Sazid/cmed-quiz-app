import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../fileloader/data/image_upload_download_repository.dart';

class LabReportListController extends IBaseController {
  var labReportList = [].obs;
  final IBaseRepository repository;
  LabReportDTO? labReportDTO;
  ImageUploadDownloadRepository? uploadDownloadRepository;

  LabReportListController({required this.repository,this.uploadDownloadRepository});

  @override
  void onInit() {
    super.onInit();
    getLabReports();
  }

  getLabReports() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getLabReportListUrl(selectedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE)).then((value) {
      isLoading.value = false;
      labReportList.value = value;
      debugPrint(value);
    });
  }

}