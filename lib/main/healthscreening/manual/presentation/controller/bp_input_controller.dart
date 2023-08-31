import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/data/screening_report_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/manual/measurementconstants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../utils/date_utils.dart';
import '../../../../../utils/utils.dart';
import '../../../../telemedicine/data/telemedicine_repository.dart';
import '../../../../useractivity/domain/data/user_activity_repository.dart';
import '../../../../useractivity/domain/dto/user_activity.dart';


class BpInputController extends IBaseController {
  final ScreeningReportRepository repository;

  BpInputController({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController dateController;
  late TextEditingController systolicController;
  late TextEditingController diastolicController;
  late TextEditingController pulseController;

  var screeningReport = MeasurementDTO().obs;

  @override
  void onInit() {
    super.onInit();
    dateController = TextEditingController();
    systolicController = TextEditingController();
    diastolicController = TextEditingController();
    pulseController = TextEditingController();
  }

  String? validateSystolic(String value) {
    if (!GetUtils.isNumericOnly(value) ||
        !GetUtils.isNumericOnly(diastolicController.value.text)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.MAX_SYSTOLIC) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.MIN_SYSTOLIC)) {
      return 'error_message_invalid_range'.tr;
    }
    if (diastolicController.value.text.isBlank == false &&
        (GetUtils.isEqual(double.parse(value),
                double.parse(diastolicController.value.text)) ||
            GetUtils.isLowerThan(double.parse(value),
                double.parse(diastolicController.value.text)))) {
      return 'error_systolic_is_equal_or_less_than_diastolic'.tr;
    }
    return null;
  }

  String? validateDiastolic(String value) {
    if (!GetUtils.isNumericOnly(value) ||
        !GetUtils.isNumericOnly(systolicController.value.text)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.MAX_DIASTOLIC) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.MIN_DIASTOLIC)) {
      return 'error_message_invalid_range'.tr;
    }
    if (systolicController.value.text.isBlank == false &&
        (GetUtils.isEqual(double.parse(value),
                double.parse(systolicController.value.text)) ||
            GetUtils.isGreaterThan(double.parse(value),
                double.parse(systolicController.value.text)))) {
      return 'error_diastolic_is_equal_or_greater_than_systolic'.tr;
    }
    return null;
  }

  String? validatePulse(String value) {
    if (value.isEmpty) return null;
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.MAX_PULSE) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.MIN_PULSE)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  bool isValidInput() {
    return screeningReportFormKey.currentState!.validate();
  }

  String getInputText() {
    String text =
        "${'label_systolic'.tr}: ${systolicController.text} ${'input_hint_systolic_bp'.tr} \n${'label_diastolic'.tr}: ${diastolicController.text} ${'input_hint_systolic_bp'.tr}";

    if (pulseController.text.isNotEmpty) {
      text += "\n${'label_pulse'.tr}: ${pulseController.text} bpm";
    }

    return text;
  }

  void sendBpAndPulseMeasurement() {
    if (isLoading.isTrue) return;
    sendUserActivity();
    final isValid = screeningReportFormKey.currentState!.validate();
    if (!isValid) return;
    screeningReportFormKey.currentState!.save();

    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.BP.value,
        measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BPAttribute.SYSTOLIC.name:
              double.parse(systolicController.value.text),
          BPAttribute.DIASTOLIC.name:
              double.parse(diastolicController.value.text),
        });

    if (pulseController.value.text.isNotEmpty) {
      var pulseMeasurement = MeasurementDTO(
          userId: selectedUserDTO.value.loggedUserProfile?.userId,
          measurementTypeCodeId: MeasurementType.PULSE_RATE.value,
          measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
          inputs: {
            PulseAttribute.PULSE_RATE.name:
                double.parse(pulseController.value.text),
          });

      repository
          .sendData(AllUrl.addMeasurementUrl(), (pulseMeasurement).toJson())
          .then((value) {
        sendBP(measurement);
      });
    } else {
      sendBP(measurement);
    }
  }

  @override
  void onClose() {
    super.onClose();
    dateController.dispose();
    systolicController.dispose();
    diastolicController.dispose();
    pulseController.dispose();
  }

  void sendBP(MeasurementDTO measurement) {
    repository
        .sendData(AllUrl.addMeasurementUrl(), (measurement).toJson())
        .then((value) {
      debugPrint(value?.toJson().toString());
      isLoading.value = false;
      if (value != null) {
        if (pulseController.value.text.isNotEmpty) {
          value.inputs?.addAll({
            BPAttribute.PULSE.name: double.parse(pulseController.value.text)
          });
        }
        screeningReport.value = value;
        isSuccess.value = true;
      }
    });
  }

  sendUserActivity() {
    Get.find<TelemedicineRepository>().getCompanies(AllUrl.geCompaniesUrl(loggedUserDTO?.id)).then((value)=>{
      if (value != null) {
        Get.find<UserActivityRepository>().sendData(
            AllUrl.sendUserActivityUrl(loggedUserDTO?.id),
            UserActivity(
                appUserId: loggedUserDTO?.id,
                memberId: currentSelectedUser.value.id != loggedUserDTO?.id ? currentSelectedUser.value.id : null,
                companyId: value.where((element) => element.companyId != null).map((e) => e.companyId!).toList(),
                isUsedApp: true,
                platform: Utils.getPlatformName()
            ).toJson()
        ),
      }
    });
  }
}
