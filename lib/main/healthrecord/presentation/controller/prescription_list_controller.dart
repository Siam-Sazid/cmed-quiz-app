import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../fileloader/data/image_upload_download_repository.dart';

class PrescriptionListController extends IBaseController {
  var prescriptionList = [].obs;
  final IBaseRepository repository;
  ImageUploadDownloadRepository? uploadDownloadRepository;

  DateTime? fromDate;
  DateTime? toDate;

  PrescriptionListController({required this.repository,this.uploadDownloadRepository});

  @override
  void onInit() {
    super.onInit();
    getPrescriptions();
  }

  getPrescriptions({fromDate, toDate}) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getPrescriptionListUrl(selectedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE, fromDate: fromDate, toDate: toDate))
        .then((value) {
      debugPrint("value:$value");
      isLoading.value = false;
      if (value != null) {
        prescriptionList.value.clear();
        prescriptionList.value = value;
      }
    });
  }
}
