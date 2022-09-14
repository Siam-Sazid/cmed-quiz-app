import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../utils/date_utils.dart';
import '../../data/i_my_health_base_repository.dart';
import '../../data/i_screening_report_base_repository.dart';
import '../../domain/dto/measurement_dto.dart';

class MyHealthDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  final IMyHealthBaseRepository repository;

  var xMaxValue = 0.0.obs;
  var yMaxValue = 0.0.obs;

  var screeningReport = MeasurementDTO().obs;

  var spotData = <FlSpot>[].obs;

  final IScreeningReportBaseRepository screeningReportRepository;

  MyHealthDetailsController(this.repository, this.screeningReportRepository);

  var screeningReportList = [].obs;

  DateTime fromDate = CustomDateUtils.getThisMonthsFirstDate();
  DateTime toDate = DateTime.now();

  @override
  void onInit() {
    screeningReport.value = argumentData[0]['screeningReport'];
    debugPrint(screeningReport.value.toString());
    super.onInit();
    getScreeningReports(fromDate: fromDate.millisecondsSinceEpoch, toDate: toDate.millisecondsSinceEpoch);
  }

  getScreeningReports({fromDate, toDate}) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    screeningReportRepository.receiveData(AllUrl.getMeasurementsUrl(
        selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
        ApiConstant.DEFAULT_PAGE_NUMBER,
        ApiConstant.PAGE_SIZE_LARGE,
        fromDate: fromDate,
        toDate: toDate))
        .then((value) {
      isLoading.value = false;
      var m = (value as List<MeasurementDTO>).where((element) => element.measurementTypeCode?.toUpperCase() == screeningReport.value.measurementTypeCode?.toUpperCase()).toList();
      screeningReportList.clear();
      screeningReportList.value = m;
      List<FlSpot> spots = [];
      for(var i = m.length-1 ; i >= 0; i-- ){
        spots.add(FlSpot(i.toDouble(), m[i].getValueY()));
      }
      xMaxValue.value = spots.length.toDouble() - 1;
      var maxY = spots.map((e) => e.y).toList().reduce(max);
      yMaxValue.value = maxY + maxY/10;
      spotData.value = spots;
      debugPrint("value:${spotData.value}");
    });
  }
}
