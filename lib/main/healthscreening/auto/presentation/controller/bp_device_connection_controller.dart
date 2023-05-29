//import 'package:cmed_health_flutter_devices_lib/bp/riocom/riocom_bp_handler.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../base/base_repositroy.dart';
import '../../../../../widget/ads/data/i_ads_repository.dart';
import '../../screen_enum.dart';

class BpDeviceConnectionController extends IBaseController {

  /*final RiocomBpHandler _riocomBpHandler = RiocomBpHandler.instance;
  final RxString status = "".obs;
  final RxString pressure = "".obs;
  final RxString result = "".obs;

  final RxString screen_status = ScreenEnum.CONNECT.name.obs;

  final RxString buttonText = 'label_connect'.tr.obs;

  final IBaseRepository repository;
  final IAdsBaseRepository? adsRepository;

  BpDeviceConnectionController(
      {required this.repository, required this.adsRepository});

  Future<void> connect() async {
    if (screen_status.value == ScreenEnum.CONNECTING.name) return;

    buttonText.value = 'label_searching'.tr;

    _riocomBpHandler.status.listen((String event) {
      debugPrint(event);
      status.value = event;
      if (event == "connecting") {
        screen_status.value = ScreenEnum.CONNECTING.name;
        buttonText.value = 'label_connecting'.tr;
      } else if (event == "disconnected") {
        screen_status.value = ScreenEnum.DISCONNECTED.name;
        buttonText.value = 'label_connect'.tr;
      } else if (event == "noDeviceFound") {
        screen_status.value = ScreenEnum.DEVICE_NOT_FOUND.name;
        buttonText.value = 'label_connect'.tr;
        // CMEDToastUtils.showErrorToast('label_device_not_found'.tr);
      } else if (event == "connected") {
        screen_status.value = ScreenEnum.CONNECTED.name;
      } else if (event == "error_gasing") {
        screen_status.value = ScreenEnum.CONNECTED.name;
        // TODO Handle error here.
      } else {
        // screen_status.value = ScreenEnum.ERROR.name;
      }
    });

    _riocomBpHandler.pressure.listen((String event) {
      if (screen_status.value != ScreenEnum.MEASURING.name) {
        screen_status.value = ScreenEnum.MEASURING.name;
      }
      pressure.value = event;
    });

    _riocomBpHandler.result.listen((String event) {
      result.value = event;
      screen_status.value = ScreenEnum.RESULT_FOUND.name;
    });

    await _riocomBpHandler.connect();
  }

  startMeasurement() {
    screen_status.value = ScreenEnum.MEASURING.name;
    _riocomBpHandler.startMeasurement();
  }

  disconnect() {
    _riocomBpHandler.disconnect();
  }

  @override
  void onClose() {
    disconnect();
    screen_status.value = ScreenEnum.DISCONNECTED.name;
  }*/
}
