import 'package:cmed_spo2_devices_lib/cmed_spo2_devices_lib.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../api/all_url.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../screen_enum.dart';

class OxygenSaturationDeviceConnectionController extends IBaseController {
  final _cmedSpO2DevicesLib = CmedSpo2DevicesLib();
  var status = <String>[].obs;
  var isSave = false.obs;
  final RxString reading = "".obs;
  RxString result = "".obs;

  var screeningReport = MeasurementDTO().obs;

  final RxString screen_status = ScreenEnum.CONNECT.name.obs;

  final RxString buttonText = 'label_connect'.tr.obs;

  final ScreeningReportRepository repository;

  OxygenSaturationDeviceConnectionController({required this.repository});

  Future<void> connect() async {
    if (screen_status.value == ScreenEnum.CONNECTING.name) return;

    buttonText.value = 'label_searching'.tr;

    _cmedSpO2DevicesLib.getStatus().listen((event) {
      debugPrint("contec_event -> $event");
      status.value = event.toString().split(":");
      if (status[0] == "CN_SEARCHING") {
        screen_status.value = ScreenEnum.SEARCHING.name;
        buttonText.value = 'label_searching'.tr;
      } else if (status[0] == "CN_DEVICE_FOUND" || status[0] == "CN_CONNECTED" || status[0] == "CN_DISCOVER_SERVICES") {
        screen_status.value = ScreenEnum.CONNECTING.name;
        buttonText.value = 'label_connecting'.tr;
      } else if (status[0] == "CN_SPO2_DATA") {
          if (screen_status.value != ScreenEnum.MEASURING.name) {
            screen_status.value = ScreenEnum.MEASURING.name;
            isLoading.value = false;
          }
          if(status[1] != "-1") {
            reading.value = status[1];
            result.value = status[1];
          }
      } else if (status[0] == "CN_DISCONNECTED") {
        screen_status.value = ScreenEnum.DISCONNECTED.name;
        buttonText.value = 'label_connect'.tr;
      } else if (status[0] == "noDeviceFound" || status[0] == "bluetoothDisabled") {
        screen_status.value = ScreenEnum.DEVICE_NOT_FOUND.name;
        buttonText.value = 'label_connect'.tr;
        // CMEDToastUtils.showErrorToast('label_device_not_found'.tr);
      } else if (status[0] == "CN_NOTIFY_SUCCESSFULLY") {
        screen_status.value = ScreenEnum.CONNECTED.name;
      } else if (event == "error_gasing" &&
          screen_status.value != ScreenEnum.CONNECTED.name) {
        // disconnect();
        Future.delayed(const Duration(milliseconds: 100))
            .then((value) => screen_status.value = ScreenEnum.CONNECTED.name);
        // TODO Handle error here.
      } else {
        // screen_status.value = ScreenEnum.ERROR.name;
      }
    });

    // _contecSpO2Handler.pressure.listen((String event) {
    //   if (screen_status.value != ScreenEnum.MEASURING.name) {
    //     screen_status.value = ScreenEnum.MEASURING.name;
    //     isLoading.value = false;
    //   }
    //   pressure.value = event;
    // });

    // Future.delayed(const Duration(milliseconds: 100)).then((value) {
    //   result.value = "115:75:80".split(":");
    //   Future.delayed(const Duration(milliseconds: 100))
    //       .then((value) => screen_status.value = ScreenEnum.RESULT_FOUND.name);
    // });
    //
    // return;

    await _cmedSpO2DevicesLib.connect();
  }

  String getInputText() {
    if (result.value.isEmpty) return '';
    return "${'label_spo2'.tr}: ${result.value}%";
  }

  startMeasurement() {
    Future.delayed(const Duration(milliseconds: 200)).then((value) {
      isLoading.value = true;
      _cmedSpO2DevicesLib.measure();
    });
  }

  disconnect() {
    isLoading.value = false;
    _cmedSpO2DevicesLib.disconnect();
    screen_status.value = ScreenEnum.DISCONNECTED.name;
  }

  void sendMeasurement() {
    if (result.value.isEmpty) return;
    if (isLoading.isTrue) return;
    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.SpO2.value,
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        inputs: {
          SPO2Attribute.SPO2.name: double.parse(result.value),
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
    _cmedSpO2DevicesLib.cancelMeasurement();
  }
}
