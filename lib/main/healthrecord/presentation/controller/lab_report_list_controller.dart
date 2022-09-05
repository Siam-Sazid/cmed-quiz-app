import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../utils/date_utils.dart';

class LabReportListController extends IBaseController {
  var labReportList = [].obs;
  final IBaseRepository repository;

  DateTime fromDate = CustomDateUtils.getThisMonthsFirstDate();
  DateTime toDate = DateTime.now();

  LabReportListController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getLabReports();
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