import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/data/screening_report_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';

class BpInputController extends IBaseController {
  final ScreeningReportRepository repository;

  BpInputController({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController systolicController;
  late TextEditingController diastolicController;

  var screeningReport = MeasurementDTO().obs;

  var systolic = '';
  var diastolic = '';

  @override
  void onInit() {
    super.onInit();
    systolicController = TextEditingController();
    diastolicController = TextEditingController();
  }

  String? validateSystolic(String value) {
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateDiastolic(String value) {
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  void sendBpMeasurement() {
    if (isLoading.isTrue) return;
    final isValid = screeningReportFormKey.currentState!.validate();
    if (!isValid) return;
    screeningReportFormKey.currentState!.save();

    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO?.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.BP.value,
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BPAttribute.SYSTOLIC.name: double.parse(systolic),
          BPAttribute.DIASTOLIC.name: double.parse(diastolic)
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
    systolicController.dispose();
    diastolicController.dispose();
  }
}
