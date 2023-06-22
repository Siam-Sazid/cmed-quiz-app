import 'package:cmed_bmi_devices_lib/cmed_bmi_devices_lib.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../screen_enum.dart';

class BmiDeviceConnectionController extends IBaseController {
  dynamic argumentData = Get.arguments;

  final _cmedBmiDevicesLib = CmedBmiDevicesLib();
  var status = <String>[].obs;
  var isSave = false.obs;
  final RxString reading = "".obs;
  RxString result = "".obs;
  RxString heightUnit = BmiUnit.FEET_INCH.name.obs;
  RxDouble heightInCm = 0.0.obs;
  RxString heightInFeet = "".obs;
  RxString heightInInch = "".obs;

  var screeningReport = MeasurementDTO().obs;

  final RxString screen_status = ScreenEnum.CONNECT.name.obs;

  final RxString buttonText = 'label_connect'.tr.obs;

  final ScreeningReportRepository repository;

  BmiDeviceConnectionController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    heightUnit.value = argumentData[0]['heightUnit'];
    heightInCm.value = argumentData[0]['heightInCm'];
    heightInFeet.value = argumentData[0]['heightInFeet'];
    heightInInch.value = argumentData[0]['heightInInch'];
  }

  Future<void> connect() async {
    if (screen_status.value == ScreenEnum.CONNECTING.name) return;

    screen_status.value = ScreenEnum.SEARCHING.name;
    buttonText.value = 'label_searching'.tr;

    _cmedBmiDevicesLib.getStatus().listen((event) {
      debugPrint("bmi_event -> $event");
      status.value = event.toString().split(":");
      if (status[0] == "CS_WEIGHT_ACTION_DEVICE_FOUND" ||
          status[0] == "CS_WEIGHT_ACTION_CONNECTING") {
        screen_status.value = ScreenEnum.CONNECTING.name;
        buttonText.value = 'label_connecting'.tr;
      } else if (status[0] == "CS_ONLINE_WEIGHT") {
        if (screen_status.value != ScreenEnum.MEASURING.name) {
          screen_status.value = ScreenEnum.MEASURING.name;
          isLoading.value = false;
        }
        if (status[1] != "-1") {
          reading.value = status[1];
          result.value = status[1];
        }
      } else if (status[0] == "CS_WEIGHT_ACTION_DISCONNECTED") {
        screen_status.value = ScreenEnum.DISCONNECTED.name;
        buttonText.value = 'label_connect'.tr;
      } else if (status[0] == "CS_WEIGHT_ACTION_DEVICE_NOT_FOUND" ||
          status[0] == "bluetoothDisabled") {
        screen_status.value = ScreenEnum.DEVICE_NOT_FOUND.name;
        buttonText.value = 'label_connect'.tr;
        // CMEDToastUtils.showErrorToast('label_device_not_found'.tr);
      } else if (status[0] == "CS_WEIGHT_ACTION_CONNECTED") {
        screen_status.value = ScreenEnum.CONNECTED.name;
      } else if (status[0] == "CS_WEIGHT_BLE_DISABLED") {
        CMEDToastUtils.showErrorToast('label_bluetooth_error'.tr);
        screen_status.value = ScreenEnum.CONNECT.name;
        buttonText.value = 'label_connect'.tr;
      } else if (status[0] == "CS_FAT_DATA") {
        // TODO Handle onGetResult here.
      } else if (event == "CS_IMPEDANCE_MEASUREMENT_FAILED") {
        // disconnect();
        Future.delayed(const Duration(milliseconds: 100))
            .then((value) => screen_status.value = ScreenEnum.CONNECTED.name);
        // TODO Handle error here.
      } else {
        // screen_status.value = ScreenEnum.ERROR.name;
      }
    });

    await _cmedBmiDevicesLib.connect();
  }

  String getInputText() {
    String text = "";
    String height = "";

    if (heightUnit.value == BmiUnit.FEET_INCH.name) {
      height =
          "${'label_height'.tr}: ${heightInFeet.value}'${heightInInch.value}\"";
    } else {
      height =
          "${'label_height'.tr}: ${heightInCm.value} ${'hint_input_height_cm'.tr}";
    }

    text = "$height \n${'label_weight'.tr}: ${reading.value}Kg";

    return text;
  }

  disconnect() {
    isLoading.value = false;
    _cmedBmiDevicesLib.disconnect();
    screen_status.value = ScreenEnum.DISCONNECTED.name;
  }

  void sendMeasurement() {
    if (result.value.isEmpty) return;
    if (isLoading.isTrue) return;
    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.BMI.value,
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BmiAttribute.HEIGHT.name: heightInCm.value,
          BmiAttribute.WEIGHT.name: result.value,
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
    disconnect();
  }

  stopMeasurement() {
    // _cmedBmiDevicesLib.cancelMeasurement();
  }
}
