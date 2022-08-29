import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../healthrecord/data/screening_report_repository.dart';
import '../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../measurementconstants.dart';

class TempInputController extends IBaseController {
  final ScreeningReportRepository repository;

  TempInputController({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController temperatureEditTextController;

  var screeningReport = MeasurementDTO().obs;

  @override
  void onInit() {
    super.onInit();
    temperatureEditTextController = TextEditingController();
  }

  String? validateTemperatureInput(String value) {
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.MAX_TEMPERATURE_F) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.MIN_TEMPERATURE_F)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  void sendMeasurement() {
    if (isLoading.isTrue) return;
    final isValid = screeningReportFormKey.currentState!.validate();
    if (!isValid) return;
    screeningReportFormKey.currentState!.save();

    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO?.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.TEMP.value,
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        inputs: {
          TemperatureAttribute.TEMP.name:
              double.parse(temperatureEditTextController.value.text),
        });

    repository
        .sendData(AllUrl.addMeasurementUrl(), (measurement).toJson())
        .then((value) {
      debugPrint(value?.toJson().toString());
      isLoading.value = false;
      if (value != null) {
        screeningReport.value = value;
        isSuccess.value = true;
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    temperatureEditTextController.dispose();
  }
}
