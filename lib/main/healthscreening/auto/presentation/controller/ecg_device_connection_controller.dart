import 'dart:convert';

import 'package:cmed_ecg_devices_lib/cmed_ecg_devices_lib.dart';
import 'package:cmed_ecg_devices_lib/ecg_graph_view.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../screen_enum.dart';

class EcgDeviceConnectionController extends IBaseController {
  final _cmedEcgDevicesLib = CmedEcgDevicesLib();
  var status = <String>[].obs;
  final RxString reading = "".obs;
  final RxString progress = "0".obs;

  var ecgResult = ECG().obs;
  var screeningReport = MeasurementDTO().obs;

  late ECGGraphViewController ecgGraphViewController;

  final RxString screen_status = ScreenEnum.CONNECT.name.obs;

  final RxString buttonText = 'label_connect'.tr.obs;

  final ScreeningReportRepository repository;

  EcgDeviceConnectionController({required this.repository});

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> connect() async {
    if (screen_status.value == ScreenEnum.CONNECTING.name) return;

    screen_status.value = ScreenEnum.SEARCHING.name;
    buttonText.value = 'label_searching'.tr;

    _cmedEcgDevicesLib.getStatus().listen((event) {
      debugPrint("ecg_event -> $event");
      status.value = event.toString().split(":");
      if (status[0] == "IK_ECG_CONNECTING") {
        screen_status.value = ScreenEnum.CONNECTING.name;
        buttonText.value = 'label_connecting'.tr;
      } else if (status[0] == "IK_ECG_CONNECTED") {
        screen_status.value = ScreenEnum.CONNECTED.name;
      } else if (status[0] == "IK_ECG_DISCONNECTED" &&
          (ecgResult.value.ecgsymps?.isEmpty?? true)) {
        screen_status.value = ScreenEnum.DISCONNECTED.name;
        buttonText.value = 'label_connect'.tr;
      } else if (status[0] == "IK_ECG_PULSE_DATA") {
        reading.value = status[1];
      } else if (status[0] == "IK_ECG_PROGRESS_DATA") {
        progress.value = status[1];
      } else if (status[0] == "IK_ECG_MEASUREMENT_DATA") {
        ecgResult.value = ECG.fromJson(jsonDecode(event.toString().replaceAll("IK_ECG_MEASUREMENT_DATA:", "")));
        screen_status.value = ScreenEnum.RESULT_FOUND.name;
      } else {
        // screen_status.value = ScreenEnum.ERROR.name;
      }
    });

    await _cmedEcgDevicesLib.connect();
  }

  String getInputText() {
    return "Result: ${ecgResult.value.ecgsymps?[0].name}";
  }

  disconnect() {
    isLoading.value = false;
    _cmedEcgDevicesLib.disconnect();
    screen_status.value = ScreenEnum.DISCONNECTED.name;
  }

  void sendMeasurement() {
    if (ecgResult.value.ecgsymps?.isEmpty?? true) return;
    if (isLoading.isTrue) return;
    isLoading.value = true;
    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.ECG.value,
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        ecgsymps: ecgResult.value.ecgsymps,
        result: ResultDTO(
            status: ecgResult.value.ecgsymps?[0].name,
            statusBn: ecgResult.value.ecgsymps?[0].sympNameBn),
        inputs: ecgResult.value.ecgval?.toJson());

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
