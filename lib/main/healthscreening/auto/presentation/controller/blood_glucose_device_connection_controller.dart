import 'package:cmed_blood_glucose_devices_lib/cmed_blood_glucose_devices_lib.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../prefkey/pref_key.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../manual/measurementconstants.dart';
import '../../screen_enum.dart';

class BloodGlucoseDeviceConnectionController extends IBaseController {
  dynamic argumentData = Get.arguments;
  final _cmedBloodGlucoseDevicesLib = CmedBloodGlucoseDevicesLib();
  var status = <String>[].obs;
  RxString result = "".obs;
  var tag = MasterDataDTO().obs;
  RxString instructionImageSrc =
      "assets/images/device/img_glucose_dnurse_first.svg".obs;
  RxString instructionTitle = 'label_glucometer_step_1'.tr.obs;
  RxString instructionDesc = 'desc_glucometer_step_1'.tr.obs;
  RxString instructionIconSrc = "".obs;
  RxBool isCenterIconOnly = true.obs;
  var iconColor = CMEDColor.textFieldIconColor.obs;
  var indicatorIcon = Icons.check_circle.obs;
  RxString stepImageSrc =
      'assets/images/device/ic_glucose_dnurse_large.svg'.obs;

  var screeningReport = MeasurementDTO().obs;

  final RxString screenStatus = ScreenEnum.CONNECT.name.obs;

  final ScreeningReportRepository repository;

  BloodGlucoseDeviceConnectionController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    tag.value = argumentData[0][MeasurementConstant.GLUCOSE_TIME_PERIOD];
    start();
  }

  Future<void> start() async {
    _cmedBloodGlucoseDevicesLib.getStatus().listen((event) {
      debugPrint("glucose_event -> $event");
      status.value = event.toString().split(":");
      if (status[0] == "DN_SP1_NOT_INSERTED") {
        onStepInit();
      } else if (status[0] == "DN_SP1_COMMUNICATING" ||
          status[0] == "DN_SP1_DEVICE_RECOGNIZING") {
        onStepOne();
      } else if (status[0] == "DN_SP1_DEVICE_RECOGNIZED" ||
          status[0] == "DN_SP1_TEST_PAPER_REMOVED") {
        Future.delayed(const Duration(milliseconds: 2000)).then((value) {
          onStepTwo();
        });
      } else if (status[0] == "DN_SP1_TEST_PAPER_INSERTED") {
        onStepThree();
      } else if (status[0] == "DN_SP1_START_TEST") {
        onStartMeasurement();
      } else if (status[0] == "DN_SP1_TEST_RESULT") {
        onGetMeasurement(status[1]);
      } else if (status[0] == "DN_SP1_OLD_TEST_PAPER_INSERTED") {
        onOldStripInserted(status[1]);
      } else if (status[0] == "ERR_TIME_OUT") {
        onTimeout(status[1]);
      } else {
        // screen_status.value = ScreenEnum.ERROR.name;
      }
    });

    await _cmedBloodGlucoseDevicesLib.connect();
  }

  void onStepInit() {
    screenStatus.value = ScreenEnum.CONNECT.name;
    instructionImageSrc.value =
        "assets/images/device/img_glucose_dnurse_first.svg";
    instructionTitle.value = 'label_glucometer_step_1'.tr;
    instructionDesc.value = 'desc_glucometer_step_1'.tr;
    instructionIconSrc.value = "";
    isCenterIconOnly.value = true;
    stepImageSrc.value = 'assets/images/device/ic_glucose_dnurse_large.svg';
  }

  void onStepOne() {
    instructionDesc.value = status[1];
    instructionImageSrc.value =
        "assets/images/device/img_glucose_dnurse_second.svg";
  }

  void onStepTwo() {
    isCenterIconOnly.value = true;
    stepImageSrc = 'assets/images/device/strip.svg'.obs;
    instructionImageSrc.value =
        "assets/images/device/img_glucose_dnurse_third.svg";
    instructionDesc.value = status[1];
    instructionTitle.value = 'label_glucometer_step_2'.tr;
  }

  void onStepThree() {
    isCenterIconOnly.value = false;
    instructionDesc.value = status[1];
    Future.delayed(const Duration(milliseconds: 3000)).then((value) {
      isCenterIconOnly.value = false;
      stepImageSrc = 'assets/images/device/strip_with_blood_sample.svg'.obs;
      instructionImageSrc.value =
          "assets/images/device/img_glucose_dnurse_fourth.svg";
      instructionDesc.value = status[1];
      instructionTitle.value = 'label_glucometer_step_3'.tr;
    });
  }

  void onStartMeasurement() {
    screenStatus.value = ScreenEnum.MEASURING.name;
  }

  void onGetMeasurement(String status) {
    result.value = status;
    screenStatus.value = ScreenEnum.RESULT_FOUND.name;
  }

  String getInputText() {
    if (result.value.isEmpty) return '';
    return "${'label_time_period'.tr}: ${getStorage.read(PrefKey.keyIsEnglishLanguageSelected) == true ? tag.value.labelEn : tag.value.labelBn} \n${'label_blood_glucose'.tr}: ${result.value} ${'input_hint_glucose'.tr}";
  }

  disconnect() {
    isLoading.value = false;
    _cmedBloodGlucoseDevicesLib.disconnect();
    screenStatus.value = ScreenEnum.CONNECT.name;
  }

  void sendMeasurement() {
    if (result.value.isEmpty) return;
    if (isLoading.isTrue) return;
    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.BLOOD_SUGAR.value,
        tag: getMeasurementTag(),
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BloodGlucoseAttribute.SUGAR.name: double.parse(result.value),
        });

    var json = measurement.toJson().toString();
    debugPrint(json);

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

  String getMeasurementTag() {
    if (tag.value.id == GlucoseTag.OGTT.tagId) {
      return GlucoseTag.OGTT.name;
    } else if (tag.value.id == GlucoseTag.FASTING.tagId) {
      return GlucoseTag.FASTING.name;
    } else {
      return GlucoseTag.RANDOM.name;
    }
  }

  void onOldStripInserted(String status) {
    isCenterIconOnly.value = false;
    stepImageSrc = 'assets/images/device/strip.svg'.obs;
    instructionDesc.value = status;
    instructionTitle.value = 'label_error'.tr;
    indicatorIcon.value = Icons.error_outline;
    iconColor.value = CMEDColor.colorRed;
  }

  void onTimeout(String status) {
    onStepInit();
    Future.delayed(const Duration(milliseconds: 1000)).then((value) {
      isCenterIconOnly.value = false;
      indicatorIcon.value = Icons.error_outline;
      iconColor.value = CMEDColor.colorRed;
      instructionDesc.value = status;
    });
  }
}
