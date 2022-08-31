import 'package:cmed_user_app_flutter/main/healthrecord/data/i_screening_report_base_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../data/i_my_health_base_repository.dart';

class MyHealthController extends IBaseController {
  var measurementList = [].obs;
  final IMyHealthBaseRepository myHealthRepository;
  final IScreeningReportBaseRepository screeningReportRepository;

  MyHealthController(
      {required this.myHealthRepository,
      required this.screeningReportRepository});


  @override
  void onInit() {
    super.onInit();
    getScreeningReports();
  }

  getScreeningReports() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    screeningReportRepository.receiveData(AllUrl.getMeasurementsUrl(selectedUserDTO?.loggedUserProfile?.userId??0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.LAST_FIVE_MEASUREMENT)).then((value) {
      isLoading.value = false;
      measurementList.value = value;
      debugPrint(value);
    });
  }
}
