import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../domain/dto/measurement_dto.dart';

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
    repository.receiveData(AllUrl.getMeasurementsUrl(selectedUserDTO?.loggedUserProfile?.userId??0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE)).then((value) {
      isLoading.value = false;
      var m = (value as List<MeasurementDTO>)
          .where((element) =>
      element.measurementTypeCode == MeasurementType.BMI.name ||
          element.measurementTypeCode == MeasurementType.TEMP.name ||
          element.measurementTypeCode == MeasurementType.BP.name ||
          element.measurementTypeCode == MeasurementType.SpO2.name ||
          element.measurementTypeCode == MeasurementType.BLOOD_SUGAR.name ||
          element.measurementTypeCode == MeasurementType.PULSE_RATE.name)
          .toList();
      screeningReportList.value = m;
      debugPrint("value:$value");
    });
  }
}
