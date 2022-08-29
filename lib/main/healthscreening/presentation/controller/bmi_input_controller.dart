import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../healthrecord/data/screening_report_repository.dart';
import '../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../measurementconstants.dart';

class BmiInputController extends IBaseController {
  final ScreeningReportRepository repository;

  BmiInputController({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController heightInFeetEditTextController;
  late TextEditingController heightInInchEditTextController;
  late TextEditingController heightInCentimeterEditTextController;
  late TextEditingController weightEditTextController;

  var heightInCentimeter = ''.obs;
  var weight = ''.obs;
  var weightUnit = BmiUnit.KG.name.obs;
  var heightUnit = BmiUnit.FEET_INCH.name.obs;

  var screeningReport = MeasurementDTO().obs;

  @override
  void onInit() {
    super.onInit();
    heightInFeetEditTextController = TextEditingController();
    heightInInchEditTextController = TextEditingController();
    heightInCentimeterEditTextController = TextEditingController();
    weightEditTextController = TextEditingController();
  }

  String? validateHeightInFeet(String value) {
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.HEIGHT_FEET_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_FEET_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateHeightInInch(String value) {
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.HEIGHT_INCH_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_INCH_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateHeightInCentimeter(String value) {
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.HEIGHT_CENTIMETER_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_CENTIMETER_MIN)) {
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
        measurementTypeCodeId: MeasurementType.SpO2.value,
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BmiAttribute.HEIGHT.name: heightInCentimeter,
          BmiAttribute.WEIGHT.name: weight.value,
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
    heightInFeetEditTextController.dispose();
    heightInInchEditTextController.dispose();
    heightInCentimeterEditTextController.dispose();
    weightEditTextController.dispose();
  }

  toggleHeightUnit() {
    if(heightUnit.value == BmiUnit.FEET_INCH.name) {
      heightUnit.value = BmiUnit.CENTIMETER.name;
    } else {
      heightUnit.value = BmiUnit.FEET_INCH.name;
    }
  }

  toggleWeightUnit() {
    if(weightUnit.value == BmiUnit.KG.name) {
      weightUnit.value = BmiUnit.LB.name;
    } else {
      weightUnit.value = BmiUnit.KG.name;
    }
  }
}
