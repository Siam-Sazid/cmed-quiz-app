import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../data/i_my_health_base_repository.dart';

class MyHealthController extends IBaseController {
  var measurementList = [].obs;
  final IMyHealthBaseRepository repository;

  MyHealthController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getScreeningReports();
  }

  getScreeningReports() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getScreeningReportListUrl()).then((value) {
      isLoading.value = false;
      measurementList.value = value;
      debugPrint(value);
    });
  }
}
