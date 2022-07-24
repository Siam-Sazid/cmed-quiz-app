import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class ScreeningReportListController extends IBaseController {
  var screeningReportList = [].obs;
  final IBaseRepository repository;

  ScreeningReportListController({required this.repository});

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
      screeningReportList.value = value;
      debugPrint(value);
    });
  }
}
