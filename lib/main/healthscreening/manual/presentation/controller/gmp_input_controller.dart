import 'package:cmed_user_app_flutter/main/useractivity/domain/data/user_activity_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../prefkey/pref_key.dart';
import '../../../../../utils/utils.dart';
import '../../../../auth/login/domain/dto/user_profile_dto.dart';
import '../../../../healthrecord/data/screening_report_repository.dart';
import '../../../../healthrecord/domain/dto/measurement_dto.dart';
import '../../../../profile/data/profile_repository.dart';
import '../../../../telemedicine/data/telemedicine_repository.dart';
import '../../../../useractivity/domain/dto/user_activity.dart';
import '../../measurementconstants.dart';


class GmpInputController extends IBaseController {
  final ScreeningReportRepository repository;
  final ProfileRepository profileRepository;

  GmpInputController(
      {required this.repository, required this.profileRepository});

  final GlobalKey<FormState> screeningReportFormKey = GlobalKey<FormState>();

  late TextEditingController dateController;
  late TextEditingController heightInFeetEditTextController;
  late TextEditingController heightInInchEditTextController;
  late TextEditingController heightInCentimeterEditTextController;
  late TextEditingController weightEditTextController;

  var heightInCentimeter = ''.obs;
  var weight = ''.obs;
  var weightUnit = GmpUnit.KG.name.obs;
  var heightUnit = GmpUnit.FEET_INCH.name.obs;

  var screeningReportHfa = MeasurementDTO().obs;
  var screeningReportWfa = MeasurementDTO().obs;
  var userProfile = UserProfile().obs;

  @override
  void onInit() {
    super.onInit();
    dateController = TextEditingController();
    heightInFeetEditTextController = TextEditingController();
    heightInInchEditTextController = TextEditingController();
    heightInCentimeterEditTextController = TextEditingController();
    weightEditTextController = TextEditingController();

    initUserProfile(selectedUserDTO.value.loggedUserProfile);
  }

  initUserProfile(UserProfile? profile) {
    userProfile.value = profile ?? UserProfile();
    if (userProfile.value.height != null && userProfile.value.height! >= 1.0) {
      heightInFeetEditTextController.text =
          Utils.getFeetFromCentimeter(userProfile.value.height).toString();
      heightInInchEditTextController.text =
          Utils.getInchFromCentimeter(userProfile.value.height)
              .toStringAsFixed(1)
              .toString();
      heightInCentimeterEditTextController.text =
          userProfile.value.height.toString();
    }
  }

  String? validateHeightInFeet(String value) {
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.HEIGHT_FEET_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_FEET_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateHeightInInch(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.HEIGHT_INCH_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_INCH_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateHeightInCentimeter(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.HEIGHT_CENTIMETER_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_CENTIMETER_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateWeight(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(double.parse(value), getMaxWeight()) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.WEIGHT_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  bool isValidInput() {
    return screeningReportFormKey.currentState!.validate();
  }

  String getInputText() {
    String text = "";
    String height = "";

    if (heightUnit.value == GmpUnit.FEET_INCH.name) {
      height =
          "${'label_height'.tr}: ${heightInFeetEditTextController.text}'${heightInInchEditTextController.text}\"";
    } else {
      height =
          "${'label_height'.tr}: ${heightInCentimeterEditTextController.text} ${'hint_input_height_cm'.tr}";
    }

    text =
        "$height \n${'label_weight'.tr}: ${weightEditTextController.text} ${weightUnit.value}";

    return text;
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
        measurementTypeCodeId: MeasurementType.BMI.value,
        measuredAt: dateController.text.isNotEmpty ? int.parse(dateController.text) : DateTime.now().millisecondsSinceEpoch,
        inputs: {
          GmpAttribute.HEIGHT.name: getHeightInCentimeter(),
          GmpAttribute.WEIGHT.name: getWeightInKg(),
        });

    Logger().e(measurement.toJson());
    repository
        .sendData(AllUrl.addMeasurementUrl(), (measurement).toJson())
        .then((value) {
      debugPrint(value?.toJson().toString());
      isLoading.value = false;

      if (value != null) {
        screeningReportHfa.value = value;
        screeningReportWfa.value = value;
        isSuccess.value = true;

        updateProfile();
      }
    });
  }

  updateProfile() {
    isLoading.value = true;
    userProfile.value.height = getHeightInCentimeter() as double?;
    profileRepository
        .updateProfile(AllUrl.getCustomProfileByUserIdUrl(userProfile.value.userId),
            userProfile.value)
        .then((value) => {
              isLoading.value = false,
              if (value != null)
                {
                  userProfile.value = value,
                  _setUpdatedProfileToLocalStorage(value),
                }
            });
  }

  _setUpdatedProfileToLocalStorage(UserProfile up) {
    selectedUserDTO.value.loggedUserProfile = up;
    getStorage.write(
        PrefKey.keySelectedUserDTO, selectedUserDTO.value.toJson());
    getStorage.write(PrefKey.keySelectedUserProfileDTO, up.toJson());
  }

  @override
  void onClose() {
    super.onClose();
    dateController.dispose();
    heightInFeetEditTextController.dispose();
    heightInInchEditTextController.dispose();
    heightInCentimeterEditTextController.dispose();
    weightEditTextController.dispose();
  }

  toggleHeightUnit() {
    if (heightUnit.value == GmpUnit.FEET_INCH.name) {
      var value = getHeightInCentimeter();
      heightUnit.value = GmpUnit.CENTIMETER.name;
      heightInCentimeterEditTextController.text =
          value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);
    } else {
      heightUnit.value = GmpUnit.FEET_INCH.name;
      var feet = Utils.getFeetFromCentimeter(
          double.parse(heightInCentimeterEditTextController.value.text));
      heightInFeetEditTextController.text =
          feet.toStringAsFixed(feet.truncateToDouble() == feet ? 0 : 0);

      var inch = Utils.getInchFromCentimeter(
          double.parse(heightInCentimeterEditTextController.value.text));
      heightInInchEditTextController.text = inch
          .toStringAsFixed(inch.truncateToDouble() == inch ? 0 : 2)
          .replaceAll(".00", "");
    }
  }

  toggleWeightUnit() {
    if (weightUnit.value == GmpUnit.KG.name) {
      weightUnit.value = GmpUnit.LB.name;
      if(weightEditTextController.text.isNotEmpty) {
        var value = double.parse(weightEditTextController.value.text) * 2.205;
        weightEditTextController.text =
            value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);
      }
    } else {
      var value = getWeightInKg();
      weightUnit.value = GmpUnit.KG.name;
      if(weightEditTextController.text.isNotEmpty) {
        weightEditTextController.text =
            value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);
      }
    }
  }

  num getHeightInCentimeter() {
    if (heightUnit.value == GmpUnit.CENTIMETER.name &&
        heightInCentimeterEditTextController.value.text.isNotEmpty) {
      return double.parse(heightInCentimeterEditTextController.value.text);
    } else if (heightInFeetEditTextController.value.text.isNotEmpty) {
      return ((double.parse(heightInFeetEditTextController.value.text) * 12.0) +
              double.parse(heightInInchEditTextController.value.text)) *
          2.54;
    } else {
      return 0;
    }
  }

  num getWeightInKg() {
    if (weightEditTextController.value.text.isEmpty) return 0;

    if (weightUnit.value == GmpUnit.KG.name) {
      return double.parse(weightEditTextController.value.text);
    } else {
      return Utils.getKgFromLb(
          double.parse(weightEditTextController.value.text));
    }
  }

  double getMaxWeight() {
    if (weightUnit.value == GmpUnit.LB.name) {
      return MeasurementConstant.WEIGHT_MAX_LB;
    }
    return MeasurementConstant.WEIGHT_MAX_KG;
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
