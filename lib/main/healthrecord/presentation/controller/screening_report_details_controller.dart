import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../data/i_screening_report_base_repository.dart';

class ScreeningReportDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  var screeningReport = MeasurementDTO().obs;

  final IScreeningReportBaseRepository repository;

  ScreeningReportDetailsController({required this.repository});

  @override
  void onInit() {
    screeningReport.value = argumentData[0]['screeningReport'];
    debugPrint(screeningReport.value.toString());
    super.onInit();
  }
}
