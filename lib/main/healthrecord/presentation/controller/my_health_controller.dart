import 'package:cmed_user_app_flutter/main/healthrecord/data/i_screening_report_base_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../enum/blood_group_enum.dart';
import '../../../../utils/utils.dart';
import '../../data/i_my_health_base_repository.dart';

class MyHealthController extends IBaseController {
  var measurementList = [].obs;

  var bmi = MeasurementDTO().obs;
  var temperature = MeasurementDTO().obs;
  var bp = MeasurementDTO().obs;
  var glucose = MeasurementDTO().obs;
  var pulse = MeasurementDTO().obs;
  var ecg = MeasurementDTO().obs;
  var bscan = MeasurementDTO().obs;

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

  getHeight() {
    return "${Utils.getFeetFromCentimeter(selectedUserDTO.value.loggedUserProfile?.height)}' ${Utils.getInchFromCentimeter(selectedUserDTO.value.loggedUserProfile?.height).toStringAsFixed(2)}''".replaceAll(".00", "");
  }

  getScreeningReports() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    screeningReportRepository
        .receiveData(AllUrl.getMyHealthMeasurementsUrl(
            selectedUserDTO.value.loggedUserProfile?.userId ?? 0,
            ApiConstant.DEFAULT_PAGE_NUMBER,
            ApiConstant.LAST_MEASUREMENT))
        .then((value) {
      isLoading.value = false;

      var m = (value as List<MeasurementDTO>).where((element) =>
          element.measurementTypeCode == MeasurementType.BMI.name ||
          element.measurementTypeCode == MeasurementType.TEMP.name ||
          element.measurementTypeCode == MeasurementType.BP.name ||
          element.measurementTypeCode == MeasurementType.SpO2.name.toUpperCase() ||
          element.measurementTypeCode == MeasurementType.BLOOD_SUGAR.name ||
          element.measurementTypeCode == MeasurementType.PULSE_RATE.name ||
          element.measurementTypeCode == MeasurementType.ECG.name ||
          element.measurementTypeCode == MeasurementType.BREAST_CANCER.name
      ).toList();

      measurementList.value = m;

      bmi.value = m.firstWhere((element) => element.measurementTypeCode == MeasurementType.BMI.name, orElse: () => MeasurementDTO());
      temperature.value = m.firstWhere((element) => element.measurementTypeCode == MeasurementType.TEMP.name, orElse: () => MeasurementDTO());
      bp.value = m.firstWhere((element) => element.measurementTypeCode == MeasurementType.BP.name, orElse: () => MeasurementDTO());
      glucose.value = m.firstWhere((element) => element.measurementTypeCode == MeasurementType.BLOOD_SUGAR.name, orElse: () => MeasurementDTO());
      pulse.value = m.firstWhere((element) => element.measurementTypeCode == MeasurementType.PULSE_RATE.name, orElse: () => MeasurementDTO());
      ecg.value = m.firstWhere((element) => element.measurementTypeCode == MeasurementType.ECG.name, orElse: () => MeasurementDTO());
      bscan.value = m.firstWhere((element) => element.measurementTypeCode == MeasurementType.BREAST_CANCER.name, orElse: () => MeasurementDTO());
      debugPrint(value.toString());
    });
  }

  String getBloodGroupFromValue() {
    if (selectedUserDTO.value.loggedUserProfile?.bloodGroup == null) {
      return "N/A";
    }
    for (BloodGroupEnum b in BloodGroupEnum.values) {
      if (b.value == selectedUserDTO.value.loggedUserProfile?.bloodGroup) {
        return b.nameEn;
      }
    }
    return "N/A";
  }
}
