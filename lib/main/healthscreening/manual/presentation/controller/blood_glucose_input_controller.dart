import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/useractivity/domain/data/user_activity_repository.dart';
import 'package:cmed_user_app_flutter/main/useractivity/domain/dto/user_activity.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../../../telemedicine/data/telemedicine_repository.dart';
import '../../measurementconstants.dart';


class BloodGlucoseInputController extends IBaseController {
  dynamic argumentData = Get.arguments;
  final ScreeningReportRepository repository;

  var tag = MasterDataDTO().obs;

  BloodGlucoseInputController({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController dateController;
  late TextEditingController bloodGlucoseEditTextController;

  var screeningReport = MeasurementDTO().obs;

  @override
  void onInit() {
    super.onInit();
    dateController = TextEditingController();
    bloodGlucoseEditTextController = TextEditingController();
    tag.value = (argumentData[0][MeasurementConstant.GLUCOSE_TIME_PERIOD] as MasterDataDTO);
    debugPrint(tag.value.toString());
  }

  String? validateGlucoseInput(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(double.parse(value), getMaxGlucoseValue()) ||
        GetUtils.isLowerThan(double.parse(value), getMinGlucoseValue())) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  bool isValidInput() {
    return screeningReportFormKey.currentState!.validate();
  }

  String getInputText() {
    return "${'label_time_period'.tr}: ${getStorage.read(PrefKey.keyIsEnglishLanguageSelected) == true ? tag.value.labelEn : tag.value.labelBn} \n${'label_blood_glucose'.tr}: ${bloodGlucoseEditTextController.text} ${'input_hint_glucose'.tr}";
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
        measurementTypeCodeId: MeasurementType.BLOOD_SUGAR.value,
        tag: getMeasurementTag(),
        measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BloodGlucoseAttribute.SUGAR.name:
              double.parse(bloodGlucoseEditTextController.value.text),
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
    super.onClose();
    dateController.dispose();
    bloodGlucoseEditTextController.dispose();
  }

  num getMaxGlucoseValue() {
    if (tag.value.id == GlucoseTag.OGTT.tagId) {
      return MeasurementConstant.MAX_GLUCOSE_OGTT;
    } else {
      return MeasurementConstant.MAX_GLUCOSE;
    }
  }

  num getMinGlucoseValue() {
    if (tag.value.id == GlucoseTag.OGTT.tagId) {
      return MeasurementConstant.MIN_GLUCOSE_OGTT;
    } else {
      return MeasurementConstant.MIN_GLUCOSE;
    }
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
