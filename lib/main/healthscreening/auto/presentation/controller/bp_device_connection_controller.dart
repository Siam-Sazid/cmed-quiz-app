import 'package:cmed_health_flutter_devices_lib/bp/riocom/riocom_bp_handler.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../screen_enum.dart';

class BpDeviceConnectionController extends IBaseController {
  final RiocomBpHandler _riocomBpHandler = RiocomBpHandler.instance;
  final RxString status = "".obs;
  var isSave = false.obs;
  final RxString pressure = "".obs;
  RxList<String> result = <String>[].obs;

  var screeningReport = MeasurementDTO().obs;

  final RxString screen_status = ScreenEnum.CONNECT.name.obs;

  final RxString buttonText = 'label_connect'.tr.obs;

  final ScreeningReportRepository repository;

  BpDeviceConnectionController({required this.repository});

  Future<void> connect() async {
    if (screen_status.value == ScreenEnum.CONNECTING.name) return;

    buttonText.value = 'label_searching'.tr;

    _riocomBpHandler.status.listen((String event) {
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

    _riocomBpHandler.pressure.listen((String event) {
      if (screen_status.value != ScreenEnum.MEASURING.name) {
        screen_status.value = ScreenEnum.MEASURING.name;
        isLoading.value = false;
      }
      pressure.value = event;
    });

    _riocomBpHandler.result.listen((String event) {
      result.value = event.split(":");
      Future.delayed(const Duration(milliseconds: 100))
          .then((value) => screen_status.value = ScreenEnum.RESULT_FOUND.name);

      // CMEDDialogs.showDoubleButtonDialog('label_measurement_store_warning'.tr,
      //     bodyText: getInputText(result),
      //     onPositiveButtonClick: () => {
      //           sendBpAndPulseMeasurement(result),
      //         },
      //     onNegativeButtonClick: () => {
      //     screen_status.value = ScreenEnum.CONNECTED.name,
      //     Get.back(),
      //         });
      // update();
    });

    // Future.delayed(const Duration(milliseconds: 100)).then((value) {
    //   result.value = "115:75:80".split(":");
    //   Future.delayed(const Duration(milliseconds: 100))
    //       .then((value) => screen_status.value = ScreenEnum.RESULT_FOUND.name);
    // });
    //
    // return;

    await _riocomBpHandler.connect();
  }

  String getInputText() {
    if (result.isEmpty) return '';
    String text =
        "${'label_systolic'.tr}: ${result[0]} ${'input_hint_systolic_bp'.tr} \n${'label_diastolic'.tr}: ${result[1]} ${'input_hint_systolic_bp'.tr}";

    if (result.length >= 3) {
      text += "\n${'label_pulse'.tr}: ${result[2]} bpm";
    }

    return text;
  }

  startMeasurement() {
    Future.delayed(const Duration(milliseconds: 200)).then((value) {
      isLoading.value = true;
      _riocomBpHandler.startMeasurement();
    });
  }

  disconnect() {
    isLoading.value = false;
    _riocomBpHandler.disconnect();
    screen_status.value = ScreenEnum.DISCONNECTED.name;
  }

  void sendBpAndPulseMeasurement() {
    if (result.isEmpty) return;
    if (isLoading.isTrue) return;
    isLoading.value = true;
    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.BP.value,
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BPAttribute.SYSTOLIC.name: double.parse(result[0]),
          BPAttribute.DIASTOLIC.name: double.parse(result[1]),
        });

    if (result.length >= 3) {
      var pulseMeasurement = MeasurementDTO(
          userId: selectedUserDTO.value.loggedUserProfile?.userId,
          measurementTypeCodeId: MeasurementType.PULSE_RATE.value,
          measuredAt: DateTime.now().millisecondsSinceEpoch,
          inputs: {
            PulseAttribute.PULSE_RATE.name: double.parse(result[2]),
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

  void sendBP(MeasurementDTO measurement) {
    repository
        .sendData(AllUrl.addMeasurementUrl(), (measurement).toJson())
        .then((value) {
      debugPrint(value?.toJson().toString());
      isLoading.value = false;
      if (value != null) {
        if (result.length >= 3) {
          value.inputs
              ?.addAll({BPAttribute.PULSE.name: double.parse(result[2])});
        }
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
