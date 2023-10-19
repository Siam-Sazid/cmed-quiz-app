import 'dart:convert';
import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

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
  var lastValue = 0.0.obs;

  var screeningReport = MeasurementDTO().obs;
  var isBP = false.obs;
  var isGLU = false.obs;
  var isBMI = false.obs;
  var isTEMP = false.obs;
  var isSPO2 = false.obs;
  var isPULSE = false.obs;
  var isMUAC = false.obs;
  var isECG = false.obs;
  var isNoDataAvailable = false.obs;

  var spotData1 = <FlSpot>[].obs;
  var spotData2 = <FlSpot>[].obs;
  var spotDates = <int, int>{}.obs;

  var tag = "".obs;

  final IScreeningReportBaseRepository screeningReportRepository;

  MyHealthDetailsController(this.repository, this.screeningReportRepository);

  var screeningReportList = [].obs;

  DateTime fromDate =
      CustomDateUtils.getFirstTime(CustomDateUtils.getThisMonthsFirstDate());
  DateTime toDate = CustomDateUtils.getLastTime(DateTime.now());

  @override
  void onInit() {
    screeningReport.value = argumentData[0]['screeningReport'];
    debugPrint(screeningReport.value.toString());
    isBP.value = screeningReport.value.measurementTypeCode == MeasurementType.BP.name;
    isGLU.value = screeningReport.value.measurementTypeCode == MeasurementType.BLOOD_SUGAR.name;
    isBMI.value = screeningReport.value.measurementTypeCode == MeasurementType.BMI.name;
    isTEMP.value = screeningReport.value.measurementTypeCode == MeasurementType.TEMP.name;
    isSPO2.value = screeningReport.value.measurementTypeCode == MeasurementType.SpO2.name.toUpperCase();
    isPULSE.value = screeningReport.value.measurementTypeCode == MeasurementType.PULSE_RATE.name;
    isMUAC.value = screeningReport.value.measurementTypeCode == MeasurementType.MUAC.name;
    isECG.value = screeningReport.value.measurementTypeCode == MeasurementType.ECG.name;

    super.onInit();
    getScreeningReports(
        fromDate: fromDate.millisecondsSinceEpoch,
        toDate: toDate.millisecondsSinceEpoch);
  }

  getScreeningReports({fromDate, toDate, String? timePeriod}) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    tag.value = timePeriod ?? "";
    screeningReportRepository
        .receiveData(AllUrl.getMeasurementsByTypeUrl(
            selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
            ApiConstant.DEFAULT_PAGE_NUMBER,
            ApiConstant.PAGE_SIZE_LARGE,
            screeningReport.value.measurementTypeCode,
            fromDate: fromDate,
            toDate: toDate))
        .then((value) {
      screeningReportList.clear();
      screeningReportList.value = value;
      if (timePeriod != null && timePeriod.isNotEmpty) {
        screeningReportList.value = screeningReportList
            .where(
                (p) => (p as MeasurementDTO).tag?.toUpperCase() == timePeriod)
            .toList();
      }

      if (screeningReportList.isEmpty) {
        isLoading.value = false;
        isNoDataAvailable.value = true;
        return;
      } else {
        isNoDataAvailable.value = false;
      }

      List<FlSpot> spots1 = [];
      List<FlSpot> spots2 = [];
      spotDates.clear();

      if (isBP.isTrue) {
        for (var i = screeningReportList.length - 1; i >= 0; i--) {
          spots1.add(FlSpot(i.toDouble(), screeningReportList[i].getValueY1()));
          spots2.add(FlSpot(i.toDouble(), screeningReportList[i].getValueY2()));
          spotDates.addAll({i: (screeningReportList[i] as MeasurementDTO).measuredAt ?? 0});
        }
      }
      else if (isECG.isTrue) {
        for (var i = screeningReportList.length - 1; i >= 0; i--) {
          Logger().e(jsonEncode(screeningReportList[i]));
          spots1.add(FlSpot(i.toDouble(), screeningReportList[i].getValueY1()));
          spotDates.addAll({i: (screeningReportList[i] as MeasurementDTO).measuredAt ?? 0});
        }
      }
      else {
        for (var i = screeningReportList.length - 1; i >= 0; i--) {
          spots1.add(FlSpot(i.toDouble(), screeningReportList[i].getValueY1()));
          spotDates.addAll({i: (screeningReportList[i] as MeasurementDTO).measuredAt ?? 0});
        }
      }

      xMaxValue.value = spots1.length.toDouble() - 1;
      var maxY = spots1.map((e) => e.y).toList().reduce(max);

      if(screeningReport.value.measurementTypeCode == MeasurementType.SpO2.name.toUpperCase()){
        yMaxValue.value = 100;
      }
      else if(screeningReport.value.measurementTypeCode == MeasurementType.ECG.name.toUpperCase()){
        yMaxValue.value = 100;
      }
      else {
        yMaxValue.value = (maxY + maxY / 10);
      }

      spotData1.value = spots1;
      spotData2.value = spots2;

      debugPrint("value:$spotData1");
      debugPrint("dates:$spotDates");
      isLoading.value = false;
    });
  }

  double getInterval() {
    if (screeningReport.value.measurementTypeCode == MeasurementType.BP.name) {
      return 40.0;
    } else if (screeningReport.value.measurementTypeCode == MeasurementType.ECG.name) {
      return 10.0;
    } else if (screeningReport.value.measurementTypeCode ==
            MeasurementType.PULSE_RATE.name ||screeningReport.value.measurementTypeCode ==
            MeasurementType.SpO2.name.toUpperCase() ||
        screeningReport.value.measurementTypeCode ==
            MeasurementType.TEMP.name) {
      return 30.0;
    } else {
      return 5;
    }
  }

  double getBottomInterval() {
    var length = spotData1.length;
    if (length > 2) {
      return (length / 1);
    } else {
      return 1.0;
    }
  }

  getTouchData(LineBarSpot spot) {
    var measurement = screeningReportList.reversed.toList()[spot.spotIndex] as MeasurementDTO;
    if(isBP.isTrue) {
      return "${measurement.getValue1()}/${measurement.getValue2()}\n${CustomDateUtils.format(measurement.measuredAt ?? 0, format: CustomDateUtils.DD_MMM_YYYY_n_HH_MM_A)}";
    } else {
      return "${spot.y}\n${CustomDateUtils.format(measurement.measuredAt ?? 0, format: CustomDateUtils.DD_MMM_YYYY_n_HH_MM_A)}";
    }
  }

  getDotColor(int index) {

    var measurement = screeningReportList.reversed.toList()[index] as MeasurementDTO;

    if(measurement.result?.colorCode != null) {
      return Color(int.parse("0xff${measurement.result?.colorCode?.replaceAll("#", "")}"));
    } else {
      return null;
    }

  }
}
