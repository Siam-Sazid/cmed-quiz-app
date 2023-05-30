import 'package:cmed_health_flutter_devices_lib/spo2/contec/contec_spo2_handler.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../screen_enum.dart';

class OxygenSaturationDeviceConnectionController extends IBaseController {
  final ContecSpo2Handler _contecSpO2Handler = ContecSpo2Handler.instance;
  final RxString status = "".obs;
  var isSave = false.obs;
  final RxString pressure = "".obs;
  RxList<String> result = <String>[].obs;

  var screeningReport = MeasurementDTO().obs;

  final RxString screen_status = ScreenEnum.CONNECT.name.obs;

  final RxString buttonText = 'label_connect'.tr.obs;

  final ScreeningReportRepository repository;

  OxygenSaturationDeviceConnectionController({required this.repository});

  Future<void> connect() async {
    if (screen_status.value == ScreenEnum.CONNECTING.name) return;

    buttonText.value = 'label_searching'.tr;

    _contecSpO2Handler.status.listen((String event) {
      debugPrint(event);
      status.value = event;
      if (event == "connecting") {
        screen_status.value = ScreenEnum.CONNECTING.name;
        buttonText.value = 'label_connecting'.tr;
      } else if (event == "disconnected" || event == "error_connection_lost") {
        screen_status.value = ScreenEnum.DISCONNECTED.name;
        buttonText.value = 'label_connect'.tr;
      } else if (event == "noDeviceFound" || event == "bluetoothDisabled") {
        screen_status.value = ScreenEnum.DEVICE_NOT_FOUND.name;
        buttonText.value = 'label_connect'.tr;
        // CMEDToastUtils.showErrorToast('label_device_not_found'.tr);
      } else if (event == "connected") {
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

    _contecSpO2Handler.result.listen((String event) {
      result.value = event.split(":");
      Future.delayed(const Duration(milliseconds: 100))
          .then((value) => screen_status.value = ScreenEnum.RESULT_FOUND.name);
    });

    // Future.delayed(const Duration(milliseconds: 100)).then((value) {
    //   result.value = "115:75:80".split(":");
    //   Future.delayed(const Duration(milliseconds: 100))
    //       .then((value) => screen_status.value = ScreenEnum.RESULT_FOUND.name);
    // });
    //
    // return;

    await _contecSpO2Handler.connect();
  }

  String getInputText() {
    if (result.isEmpty) return '';
    return "${'label_spo2'.tr}: ${result[0]}%";
  }

  startMeasurement() {
    Future.delayed(const Duration(milliseconds: 200)).then((value) {
      isLoading.value = true;
      _contecSpO2Handler.startMeasurement();
    });
  }

  disconnect() {
    isLoading.value = false;
    _contecSpO2Handler.disconnect();
    screen_status.value = ScreenEnum.DISCONNECTED.name;
  }

  void sendMeasurement() {
    if (result.isEmpty) return;
    if (isLoading.isTrue) return;
    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.SpO2.value,
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        inputs: {
          SPO2Attribute.SPO2.name: double.parse(result[0]),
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
}
