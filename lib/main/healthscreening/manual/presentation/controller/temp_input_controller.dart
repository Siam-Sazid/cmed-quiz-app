import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../utils/utils.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../../../telemedicine/data/telemedicine_repository.dart';
import '../../../../useractivity/domain/data/user_activity_repository.dart';
import '../../../../useractivity/domain/dto/user_activity.dart';
import '../../measurementconstants.dart';


class TempInputController extends IBaseController {
  final ScreeningReportRepository repository;

  TempInputController({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController dateController;
  late TextEditingController temperatureEditTextController;

  var temperatureUnit = TemperatureUnit.FAHRENHEIT.name.obs;

  var screeningReport = MeasurementDTO().obs;

  @override
  void onInit() {
    super.onInit();
    dateController = TextEditingController();
    temperatureEditTextController = TextEditingController();
  }

  String? validateTemperatureInput(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value),
            temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name
                ? MeasurementConstant.MAX_TEMPERATURE_F
                : MeasurementConstant.MAX_TEMPERATURE_C) ||
        GetUtils.isLowerThan(
            double.parse(value),
            temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name
                ? MeasurementConstant.MIN_TEMPERATURE_F
                : MeasurementConstant.MIN_TEMPERATURE_C)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  bool isValidInput() {
    return screeningReportFormKey.currentState!.validate();
  }

  String getInputText() {
    String text = "${'label_body_temp'.tr}: ${temperatureEditTextController.text}";
    if(temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name) {
      return "$text°F";
    } else {
      return "$text°C";
    }
  }

  void sendMeasurement() {
    if (isLoading.isTrue) return;
    sendUserActivity();
    final isValid = screeningReportFormKey.currentState!.validate();
    if (!isValid) return;
    screeningReportFormKey.currentState!.save();

    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.TEMP.value,
        measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
        inputs: {
          TemperatureAttribute.TEMP.name: double.parse(temperatureUnit.value ==
                  TemperatureUnit.FAHRENHEIT.name
              ? temperatureEditTextController.text
              : getTemperatureInFahrenheit(temperatureEditTextController.text)),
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
    dateController.dispose();
    temperatureEditTextController.dispose();
  }

  toggleTemperatureUnit() {
    if (temperatureUnit.value == TemperatureUnit.FAHRENHEIT.name) {
      temperatureUnit.value = TemperatureUnit.CELSIUS.name;
      var value =
          ((double.parse(temperatureEditTextController.value.text) - 32) * 5) /
              9;
      temperatureEditTextController.text =
          value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);
    } else {
      temperatureUnit.value = TemperatureUnit.FAHRENHEIT.name;
      temperatureEditTextController.text =
          getTemperatureInFahrenheit(temperatureEditTextController.text);
    }
    debugPrint(temperatureEditTextController.text.toString());
  }

  String getTemperatureInFahrenheit(String text) {
    var value =
        ((double.parse(temperatureEditTextController.value.text) * 9) / 5) + 32;
    return value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 1);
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
