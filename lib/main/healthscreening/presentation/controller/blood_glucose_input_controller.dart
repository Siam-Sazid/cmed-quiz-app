import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../healthrecord/data/screening_report_repository.dart';
import '../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../measurementconstants.dart';

class BloodGlucoseInputController extends IBaseController {
  dynamic argumentData = Get.arguments;
  final ScreeningReportRepository repository;

  var tagId = ''.obs;

  BloodGlucoseInputController({required this.repository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController bloodGlucoseEditTextController;

  var screeningReport = MeasurementDTO().obs;

  @override
  void onInit() {
    super.onInit();
    bloodGlucoseEditTextController = TextEditingController();
    tagId.value = (argumentData[0][MeasurementConstant.GLUCOSE_TIME_PERIOD]
            as MasterDataDTO)
        .id.toString();
    debugPrint(tagId.value.toString());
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

  void sendMeasurement() {
    if (isLoading.isTrue) return;
    final isValid = screeningReportFormKey.currentState!.validate();
    if (!isValid) return;
    screeningReportFormKey.currentState!.save();

    isLoading.value = true;

    var measurement = MeasurementDTO(
        userId: selectedUserDTO.value.loggedUserProfile?.userId,
        measurementTypeCodeId: MeasurementType.BLOOD_SUGAR.value,
        tag: getMeasurementTag(),
        measuredAt: DateTime.now().millisecondsSinceEpoch,
        inputs: {
          BloodGlucoseAttribute.SUGAR.name:
              double.parse(bloodGlucoseEditTextController.value.text),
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
    bloodGlucoseEditTextController.dispose();
  }

  num getMaxGlucoseValue() {
    if (tagId.value == GlucoseTag.OGTT.tagId.toString()) {
      return MeasurementConstant.MAX_GLUCOSE_OGTT;
    } else {
      return MeasurementConstant.MAX_GLUCOSE;
    }
  }

  num getMinGlucoseValue() {
    if (tagId.value == GlucoseTag.OGTT.tagId.toString()) {
      return MeasurementConstant.MIN_GLUCOSE_OGTT;
    } else {
      return MeasurementConstant.MIN_GLUCOSE;
    }
  }

  String getMeasurementTag() {
    if (tagId.value == GlucoseTag.OGTT.tagId.toString()) {
      return GlucoseTag.OGTT.name;
    } else if (tagId.value == GlucoseTag.FASTING.tagId.toString()) {
      return GlucoseTag.FASTING.name;
    } else {
      return GlucoseTag.RANDOM.name;
    }
  }
}
