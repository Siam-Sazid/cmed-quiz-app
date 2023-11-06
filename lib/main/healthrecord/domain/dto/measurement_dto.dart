import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/sidemenu/menu_dashboard_page.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../base/base_dto.dart';
import '../../../../common/dto/location_dto.dart';

class MeasurementDTO extends BaseDTO {
  Map<String, dynamic>? inputs;
  List<Ecgsymps>? ecgsymps;
  int? outcome;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? createdById;
  int? updatedById;
  int? memberId;
  int? appId;
  int? clientId;
  int? userId;
  String? userUuid;
  String? userFullName;
  String? userFullNameBn;
  String? userPhoneNumber;
  int? userDateOfBirth;
  MasterDataDTO? userBloodGroup;
  int? gender;
  String? userEmail;
  String? userNid;
  int? measurementTypeCodeId;
  String? measurementTypeName;
  String? measurementTypeCode;
  int? bundleId;
  ResultDTO? result;
  int? measuredAt;
  String? ecgGraphValue;
  String? tag;
  Location? location;
  bool? offline;
  String? createdByUuid;
  int? companyId;

  MeasurementDTO(
      {this.inputs,
      this.ecgsymps,
      this.outcome,
      this.id,
      this.uuid,
      this.createdAt,
      this.lastUpdated,
      this.createdById,
      this.updatedById,
      this.memberId,
      this.appId,
      this.clientId,
      this.userId,
      this.userUuid,
      this.userFullName,
      this.userFullNameBn,
      this.userPhoneNumber,
      this.userDateOfBirth,
      this.userBloodGroup,
      this.gender,
      this.userEmail,
      this.userNid,
      this.measurementTypeCodeId,
      this.measurementTypeName,
      this.measurementTypeCode,
      this.bundleId,
      this.result,
      this.measuredAt,
      this.ecgGraphValue,
      this.tag,
      this.location,
      this.offline,
      this.createdByUuid,
      this.companyId});

  MeasurementDTO.fromJson(Map<String, dynamic> json) {
    inputs = json['inputs'];
    if (json['ecgsymps'] != null) {
      ecgsymps = <Ecgsymps>[];
      json['ecgsymps'].forEach((v) {
        ecgsymps!.add(Ecgsymps.fromJson(v));
      });
    }
    outcome = json['outcome'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    memberId = json['member_id'];
    appId = json['app_id'];
    clientId = json['client_id'];
    userId = json['user_id'];
    userUuid = json['user_uuid'];
    userFullName = json['user_full_name'];
    userFullNameBn = json['user_full_name_bn'];
    userPhoneNumber = json['user_phone_number'];
    userDateOfBirth = json['user_date_of_birth'];
    userBloodGroup = json['user_blood_group'] != null
        ? MasterDataDTO.fromJson(json['user_blood_group'])
        : null;
    gender = json['gender'];
    userEmail = json['user_email'];
    userNid = json['user_nid'];
    measurementTypeCodeId = json['measurement_type_code_id'];
    measurementTypeName = json['measurement_type_name'];
    measurementTypeCode = json['measurement_type_code'];
    bundleId = json['bundle_id'];
    result = json['result'] != null ? ResultDTO.fromJson(json['result']) : null;
    measuredAt = json['measured_at'];
    ecgGraphValue = json['ecg_graph_value'];
    tag = json['tag'];
    location =
        json['location'] != null ? Location.fromJson(json['location']) : null;
    offline = json['offline'];
    createdByUuid = json['created_by_uuid'];
    companyId = json['company_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (inputs != null) {
      data['inputs'] = inputs;
    }
    if (ecgsymps != null) {
      data['ecgsymps'] = ecgsymps!.map((v) => v.toJson()).toList();
    }
    data['outcome'] = outcome;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['created_by_id'] = createdById;
    data['updated_by_id'] = updatedById;
    data['member_id'] = memberId;
    data['app_id'] = appId;
    data['client_id'] = clientId;
    data['user_id'] = userId;
    data['user_uuid'] = userUuid;
    data['user_full_name'] = userFullName;
    data['user_full_name_bn'] = userFullNameBn;
    data['user_phone_number'] = userPhoneNumber;
    data['user_date_of_birth'] = userDateOfBirth;
    if (userBloodGroup != null) {
      data['user_blood_group'] = userBloodGroup!.toJson();
    }
    data['gender'] = gender;
    data['user_email'] = userEmail;
    data['user_nid'] = userNid;
    data['measurement_type_code_id'] = measurementTypeCodeId;
    data['measurement_type_name'] = measurementTypeName;
    data['measurement_type_code'] = measurementTypeCode;
    data['bundle_id'] = bundleId;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    data['measured_at'] = measuredAt;

    data['ecg_graph_value'] = ecgGraphValue;
    data['tag'] = tag;
    if (location != null) {
      data['location'] = location!.toJson();
    }
    data['offline'] = offline;
    data['created_by_uuid'] = createdByUuid;
    data['company_id'] = companyId;
    return data;
  }

  static List<MeasurementDTO> listFromJson(list) =>
      List<MeasurementDTO>.from(list.map((x) => MeasurementDTO.fromJson(x)));

  getStatus() {
    if (getStorage.read(PrefKey.keyIsEnglishLanguageSelected) == null) {
      return result?.status;
    } else if (getStorage.read(PrefKey.keyIsEnglishLanguageSelected)) {
      return result?.status;
    } else {
      return result?.statusBn;
    }
  }

  String getMeasurementValueWithUnitString() {
    String value = "";
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value =
          '${inputs![BPAttribute.SYSTOLIC.name]}/${inputs![BPAttribute.DIASTOLIC.name]} mmHg'
              .replaceAll(".0", "");
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = '${result?.value?.toStringAsFixed(result?.value?.truncateToDouble() == result?.value ? 0 : 2) ?? ""} kg/m\u00B2';
    } else if (measurementTypeCodeId == MeasurementType.BLOOD_SUGAR.value) {
      value = '${inputs![BloodGlucoseAttribute.SUGAR.name]} mmol/L';
    } else if (measurementTypeCodeId == MeasurementType.TEMP.value) {
      value = '${inputs![TemperatureAttribute.TEMP.name]}\u2109';
    } else if (measurementTypeCodeId == MeasurementType.PULSE_RATE.value) {
      value = '${inputs![PulseAttribute.PULSE_RATE.name]} bpm';
    } else if (measurementTypeCodeId == MeasurementType.RESPIRATION_RATE.value) {
      value = '${inputs!["RESPIRATION_RATE"]}'.replaceAll(".0", "");
    } else if (measurementTypeCodeId == MeasurementType.ECG.value) {
    } else if (measurementTypeCodeId == MeasurementType.SpO2.value) {
      value = '${inputs![SPO2Attribute.SPO2.name]}%';
    } else if (measurementTypeCodeId == MeasurementType.MUAC.value) {
      value = '${result?.value ?? ""} cm';
    } else if (measurementTypeCodeId == MeasurementType.HFA.value) {
      value = '${result?.value ?? ""}';
    } else if (measurementTypeCodeId == MeasurementType.WFA.value) {
      value = '${result?.value ?? ""}';
    } else if (measurementTypeCodeId == MeasurementType.CORONA_COVID19_V2.value || measurementTypeCodeId == MeasurementType.COVID19.value) {
    } else if (measurementTypeCodeId == MeasurementType.WAVE_COUNT.value) {
    } else if (measurementTypeCodeId == MeasurementType.BREAST_CANCER.value) {
    }
    return value;
  }

  String getMeasurementNameString() {
    String value = "";
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = 'label_blood_pressure'.tr;
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = 'label_bmi'.tr;
    } else if (measurementTypeCodeId == MeasurementType.BLOOD_SUGAR.value) {
      value = 'label_blood_glucose'.tr;
    } else if (measurementTypeCodeId == MeasurementType.TEMP.value) {
      value = 'label_temperature'.tr;
    } else if (measurementTypeCodeId == MeasurementType.PULSE_RATE.value) {
      value = 'label_pulse_rate'.tr;
    } else if (measurementTypeCodeId == MeasurementType.RESPIRATION_RATE.value) {
      value = 'label_respiration_rate'.tr;
    } else if (measurementTypeCodeId == MeasurementType.ECG.value) {
      value = 'label_ecg'.tr;
    } else if (measurementTypeCodeId == MeasurementType.SpO2.value) {
      value = 'label_oxygen_saturation'.tr;
    } else if (measurementTypeCodeId == MeasurementType.MUAC.value) {
      value = 'label_muac'.tr;
    } else if (measurementTypeCodeId == MeasurementType.HFA.value) {
      value = 'label_hfa'.tr;
    } else if (measurementTypeCodeId == MeasurementType.WFA.value) {
      value = 'label_wfa'.tr;
    } else if (measurementTypeCodeId == MeasurementType.CORONA_COVID19_V2.value || measurementTypeCodeId == MeasurementType.COVID19.value) {
      value = 'label_covid'.tr;
    } else if (measurementTypeCodeId == MeasurementType.BREAST_CANCER.value) {
      value = 'label_breast_cancer'.tr;
    } else {
      value = measurementTypeName ?? "";
    }
    return value;
  }

  String getMeasurementValueString() {
    String value = "";
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value =
          '${inputs![BPAttribute.SYSTOLIC.name]}/${inputs![BPAttribute.DIASTOLIC.name]}'
              .replaceAll(".0", "");
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = result?.value?.toStringAsFixed(
              result?.value?.truncateToDouble() == result?.value ? 0 : 2) ??
          "";
    } else if (measurementTypeCodeId == MeasurementType.BLOOD_SUGAR.value) {
      value = '${inputs![BloodGlucoseAttribute.SUGAR.name]}';
    } else if (measurementTypeCodeId == MeasurementType.TEMP.value) {
      value = '${inputs![TemperatureAttribute.TEMP.name]}';
    } else if (measurementTypeCodeId == MeasurementType.PULSE_RATE.value) {
      value = '${inputs![PulseAttribute.PULSE_RATE.name]}';
    } else if (measurementTypeCodeId ==
        MeasurementType.RESPIRATION_RATE.value) {
      value = '${inputs!["RESPIRATION_RATE"]}'.replaceAll(".0", "");
    } else if (measurementTypeCodeId == MeasurementType.ECG.value) {
    } else if (measurementTypeCodeId == MeasurementType.SpO2.value) {
      value = '${inputs![SPO2Attribute.SPO2.name]}';
    } else if (measurementTypeCodeId == MeasurementType.MUAC.value) {
      value = '${result?.value ?? ""}';
    } else if (measurementTypeCodeId == MeasurementType.HFA.value) {
      value = '${result?.value ?? ""}';
    } else if (measurementTypeCodeId == MeasurementType.WFA.value) {
      value = '${result?.value ?? ""}';
    } else if (measurementTypeCodeId ==
            MeasurementType.CORONA_COVID19_V2.value ||
        measurementTypeCodeId == MeasurementType.COVID19.value) {
    }
    else if (measurementTypeCodeId == MeasurementType.WAVE_COUNT.value) {}
    else if (measurementTypeCodeId == MeasurementType.BREAST_CANCER.value) {
      value = '${result?.value ?? ""}';
    }
    return value;
  }

  String getMeasurementUnitString() {
    String unit = "";
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      unit = 'mmHg';
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      unit = 'kg/m\u00B2';
    } else if (measurementTypeCodeId == MeasurementType.BLOOD_SUGAR.value) {
      unit = 'mmol/L';
    } else if (measurementTypeCodeId == MeasurementType.TEMP.value) {
      unit = 'Fahrenheit';
    } else if (measurementTypeCodeId == MeasurementType.PULSE_RATE.value) {
      unit = 'bpm';
    } else if (measurementTypeCodeId ==
        MeasurementType.RESPIRATION_RATE.value) {
    } else if (measurementTypeCodeId == MeasurementType.ECG.value) {
    } else if (measurementTypeCodeId == MeasurementType.SpO2.value) {
      unit = '%';
    } else if (measurementTypeCodeId == MeasurementType.MUAC.value) {
      unit = 'cm';
    } else if (measurementTypeCodeId == MeasurementType.HFA.value) {
    } else if (measurementTypeCodeId == MeasurementType.WFA.value) {
    } else if (measurementTypeCodeId ==
            MeasurementType.CORONA_COVID19_V2.value ||
        measurementTypeCodeId == MeasurementType.COVID19.value) {
    } else if (measurementTypeCodeId == MeasurementType.WAVE_COUNT.value) {}
    return unit;
  }

  String? getValue1Title() {
    String? value;
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = BPAttribute.getDisplayName(BPAttribute.SYSTOLIC);
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = BmiAttribute.getDisplayName(BmiAttribute.HEIGHT);
    } else if (measurementTypeCodeId == MeasurementType.TEMP.value ||
        measurementTypeCodeId == MeasurementType.SpO2.value ||
        measurementTypeCodeId == MeasurementType.PULSE_RATE.value ||
        measurementTypeCodeId == MeasurementType.BLOOD_SUGAR.value) {
      value = getMeasurementNameString();
    }
    return value;
  }

  String getShortName() {
    String value = '';
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = "BP";
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = "BMI";
    } else if (measurementTypeCodeId == MeasurementType.BLOOD_SUGAR.value) {
      value = "GLU";
    } else if (measurementTypeCodeId == MeasurementType.ECG.value) {
      value = "ECG";
    } else if (measurementTypeCodeId == MeasurementType.TEMP.value) {
      value = "TEM";
    } else if (measurementTypeCodeId == MeasurementType.PULSE_RATE.value) {
      value = "PUL";
    } else if (measurementTypeCodeId == MeasurementType.COVID19.value || measurementTypeCodeId == MeasurementType.CORONA_COVID19_V2.value) {
      value = "COV";
    } else if (measurementTypeCodeId == MeasurementType.SpO2.value) {
      value = SPO2Attribute.SPO2.name;
    } else if (measurementTypeCodeId == MeasurementType.RESPIRATION_RATE.value) {
      value = "RSP";
    }
    return value;
  }

  String getShortMyHealthName() {
    String value = '';
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = "BP";
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = "BMI";
    } else if (measurementTypeCodeId == MeasurementType.BLOOD_SUGAR.value) {
      value = "CBG";
    } else if (measurementTypeCodeId == MeasurementType.ECG.value) {
      value = "ECG";
    } else if (measurementTypeCodeId == MeasurementType.TEMP.value) {
      value = "Temp";
    } else if (measurementTypeCodeId == MeasurementType.PULSE_RATE.value) {
      value = "PUL";
    } else if (measurementTypeCodeId == MeasurementType.COVID19.value ||
        measurementTypeCodeId == MeasurementType.CORONA_COVID19_V2.value) {
      value = "COV";
    } else if (measurementTypeCodeId == MeasurementType.SpO2.value) {
      value = SPO2Attribute.SPO2.name;
    } else if (measurementTypeCodeId ==
        MeasurementType.RESPIRATION_RATE.value) {
      value = "RSP";
    }
    return value;
  }

  String getValue2Title() {
    String value = "";
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = BPAttribute.getDisplayName(BPAttribute.DIASTOLIC);
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = 'label_bmi'.tr;
    }
    return value;
  }

  String? getValue3Title() {
    String? value;
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = BPAttribute.getDisplayName(BPAttribute.PULSE);
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = BmiAttribute.getDisplayName(BmiAttribute.WEIGHT);
    }
    return value;
  }

  String? getValue1() {
    String? value;
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = inputs![BPAttribute.SYSTOLIC.name]?.toStringAsFixed(
              inputs![BPAttribute.SYSTOLIC.name]?.truncateToDouble() ==
                      inputs![BPAttribute.SYSTOLIC.name]
                  ? 0
                  : 2) ??
          "";
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value =
          "${Utils.getFeetFromCentimeter(inputs![BmiAttribute.HEIGHT.name])}' ${Utils.getInchFromCentimeter(inputs![BmiAttribute.HEIGHT.name]).toStringAsFixed(1)}''"
              .replaceAll(".00", "")
              .replaceAll(".0", "");
    } else if (measurementTypeCodeId == MeasurementType.SpO2.value) {
      value = inputs![SPO2Attribute.SPO2.name]?.toStringAsFixed(
              inputs![SPO2Attribute.SPO2.name]?.truncateToDouble() ==
                      inputs![SPO2Attribute.SPO2.name]
                  ? 0
                  : 2) ??
          "";
    } else if (measurementTypeCodeId == MeasurementType.PULSE_RATE.value) {
      value = inputs![PulseAttribute.PULSE_RATE.name]?.toStringAsFixed(
              inputs![PulseAttribute.PULSE_RATE.name]?.truncateToDouble() ==
                      inputs![PulseAttribute.PULSE_RATE.name]
                  ? 0
                  : 2) ??
          "";
    } else if (measurementTypeCodeId == MeasurementType.TEMP.value) {
      value =
          "${inputs![TemperatureAttribute.TEMP.name]?.toStringAsFixed(inputs![TemperatureAttribute.TEMP.name]?.truncateToDouble() == inputs![TemperatureAttribute.TEMP.name] ? 0 : 2) ?? ""}";
    } else if (measurementTypeCodeId == MeasurementType.BLOOD_SUGAR.value) {
      value = inputs![BloodGlucoseAttribute.SUGAR.name]?.toStringAsFixed(
              inputs![BloodGlucoseAttribute.SUGAR.name]?.truncateToDouble() ==
                      inputs![BloodGlucoseAttribute.SUGAR.name]
                  ? 0
                  : 2) ??
          "";
    } else if (measurementTypeCodeId == MeasurementType.BMI.value ||
        measurementTypeCodeId == MeasurementType.TEMP.value) {
      value = result?.value?.toStringAsFixed(
              result?.value?.truncateToDouble() == result?.value ? 0 : 2) ??
          "";
    }
    return value;
  }

  String? getValue2() {
    String? value;
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = inputs![BPAttribute.DIASTOLIC.name]?.toStringAsFixed(
              inputs![BPAttribute.DIASTOLIC.name]?.truncateToDouble() ==
                      inputs![BPAttribute.DIASTOLIC.name]
                  ? 0
                  : 2) ??
          "";
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = result?.value?.toStringAsFixed(
              result?.value?.truncateToDouble() == result?.value ? 0 : 2) ??
          "";
    }
    return value;
  }

  double getValueY1() {
    double value = 0.0;
    if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = result?.value ?? 0.0;
    } else if (measurementTypeCodeId == MeasurementType.ECG.value) {
      value = inputs?['pressure']?? 0.0;
    } else if (measurementTypeCodeId == MeasurementType.BREAST_CANCER.value) {
      value = result?.value ?? 0.0;
    } else {
      value = double.parse(getValue1() ?? "0");
    }
    return value;
  }

  double getValueY2() {
    return double.parse(getValue2() ?? "0");
  }

  String? getValue3() {
    String? value;
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = inputs![BPAttribute.PULSE.name]?.toStringAsFixed(
              inputs![BPAttribute.PULSE.name]?.truncateToDouble() ==
                      inputs![BPAttribute.PULSE.name]
                  ? 0
                  : 2) ??
          "";
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = inputs![BmiAttribute.WEIGHT.name]?.toStringAsFixed(
              inputs![BmiAttribute.WEIGHT.name]?.truncateToDouble() ==
                      inputs![BmiAttribute.WEIGHT.name]
                  ? 0
                  : 2) ??
          "";
    }
    return value;
  }

  String getValue1Unit() {
    String value = "";
    if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = "Feet Inch";
    } else {
      value = getMeasurementUnitString();
    }
    return value;
  }

  String getValue2Unit() {
    String value = "";
    value = getMeasurementUnitString();
    return value;
  }

  String getValue3Unit() {
    String value = "";
    if (measurementTypeCodeId == MeasurementType.BMI.value) {
      value = "Kilogram";
    } else if (measurementTypeCodeId == MeasurementType.BP.value) {
      value = "bpm";
    } else {
      value = getMeasurementValueWithUnitString();
    }
    return value;
  }

  int getColorCode() {
    return int.parse(result?.colorCode?.replaceAll('#', '0xff') ??
        Colors.black54.value.toString());
  }

  String getStatusAssetPath() {
    var path = "";
    if (result?.status?.toUpperCase() == "NORMAL") {
      path = "assets/images/healthrecord/ic_check.svg";
    } else {
      path = "assets/images/healthrecord/ic_exclamatory.svg";
    }
    return path;
  }

  String getAssetPath() {
    var path = "";
    if (measurementTypeCodeId == MeasurementType.BP.value) {
      path = "assets/images/measurement/bp.svg";
    } else if (measurementTypeCodeId == MeasurementType.BMI.value) {
      path = "assets/images/measurement/bmi.svg";
    } else if (measurementTypeCodeId == MeasurementType.BLOOD_SUGAR.value) {
      path = "assets/images/measurement/glucose.svg";
    } else if (measurementTypeCodeId == MeasurementType.TEMP.value) {
      path = "assets/images/measurement/temp.svg";
    } else if (measurementTypeCodeId == MeasurementType.PULSE_RATE.value) {
      path = "assets/images/screening/ic_pulse.svg";
    } else if (measurementTypeCodeId ==
        MeasurementType.RESPIRATION_RATE.value) {
      path = "assets/images/screening/ic_pulse.svg";
    } else if (measurementTypeCodeId == MeasurementType.ECG.value) {
      path = "assets/images/screening/ic_ecg.svg";
    } else if (measurementTypeCodeId == MeasurementType.SpO2.value) {
      path = "assets/images/measurement/oxygen.svg";
    } else if (measurementTypeCodeId == MeasurementType.MUAC.value) {
      path = "assets/images/screening/ic_muac.svg";
    } else if (measurementTypeCodeId == MeasurementType.HFA.value) {
      // path = "assets/images/screening/ic_bp.svg";
    } else if (measurementTypeCodeId == MeasurementType.WFA.value) {
      // path = "assets/images/screening/ic_bp.svg";
    } else if (measurementTypeCodeId ==
            MeasurementType.CORONA_COVID19_V2.value ||
        measurementTypeCodeId == MeasurementType.COVID19.value) {
      // path = "assets/images/screening/ic_bp.svg";
    } else if (measurementTypeCodeId == MeasurementType.WAVE_COUNT.value) {
      // path = "assets/images/screening/ic_bp.svg";
    } else if (measurementTypeCodeId == MeasurementType.BREAST_CANCER.value) {
      path = "assets/images/screening/ic_bscan.svg";
    }
    return path;
  }

  getAdviceAndSuggestion() {
    return "${getAdvice()}\n${getSuggestion()}";
  }

  getAdvice() {
    if (getStorage.read(PrefKey.keyIsEnglishLanguageSelected)) {
      return result?.engAdvice;
    } else {
      return result?.bnAdvice;
    }
  }

  getSuggestion() {
    if (getStorage.read(PrefKey.keyIsEnglishLanguageSelected)) {
      return getSuggestionEn(result?.suggestion ?? "");
    } else {
      return result?.suggestionBn;
    }
  }

  getSuggestionEn(String suggestion) {
    if (suggestion.contains("ওজন বাড়াতে হবে")) {
      return (suggestion
              .replaceAll("আপনাকে কমপক্ষে", "You have to increase ")
              .replaceAll("আপনাকে", "You have to increase ")
              .replaceAll("ওজন বাড়াতে হবে", " weight.")
              .replaceAll("kg", " kg")
              .replaceAll("।", ""))
          .trim();
    } else if (suggestion.contains("ওজন কমাতে হবে")) {
      return (suggestion
              .replaceAll("আপনাকে কমপক্ষে", "You have to reduce ")
              .replaceAll("আপনাকে", "You have to reduce ")
              .replaceAll("ওজন কমাতে হবে", " weight.")
              .replaceAll("kg", " kg"))
          .trim();
    } else {
      return suggestion;
    }
  }
}

class ResultDTO extends BaseDTO {
  double? value;
  String? status;
  String? severity;
  String? remarks;
  String? suggestion;
  String? suggestionBn;
  String? engAdvice;
  String? bnAdvice;
  String? colorCode;
  String? statusBn;

  ResultDTO(
  {this.value,
      this.status,
      this.severity,
      this.remarks,
      this.suggestion,
      this.suggestionBn,
      this.engAdvice,
      this.bnAdvice,
      this.colorCode,
      this.statusBn});

  ResultDTO.fromJson(Map<String, dynamic> json) {
    value = json['value'];
    status = json['status'];
    severity = json['severity'];
    remarks = json['remarks'];
    suggestion = json['suggestion'];
    suggestionBn = json['suggestion_bn'];
    engAdvice = json['eng_advice'];
    bnAdvice = json['bn_advice'];
    colorCode = json['color_code'];
    statusBn = json['status_bn'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['value'] = value;
    data['status'] = status;
    data['severity'] = severity;
    data['remarks'] = remarks;
    data['suggestion'] = suggestion;
    data['suggestion_bn'] = suggestionBn;
    data['eng_advice'] = engAdvice;
    data['bn_advice'] = bnAdvice;
    data['color_code'] = colorCode;
    data['status_bn'] = statusBn;
    return data;
  }

  static List<ResultDTO> listFromJson(list) =>
      List<ResultDTO>.from(list.map((x) => ResultDTO.fromJson(x)));
}

enum MeasurementType {
  BP(1),
  TEMP(2),
  BMI(3),
  BLOOD_SUGAR(4),
  PULSE_RATE(5),
  RESPIRATION_RATE(6),
  WAVE_COUNT(9),
  ECG(7),
  SpO2(8),
  MUAC(10),
  COVID19(11),
  CORONA_COVID19_V2(12),
  BREAST_CANCER(15),
  HFA(16),
  WFA(17);

  const MeasurementType(this.value);

  final int value;
}

enum BPAttribute {
  SYSTOLIC("Systolic", "সিস্টোলিক"),
  DIASTOLIC("Diastolic", "ডায়াস্টলিক"),
  PULSE("Pulse", "পালস্‌");

  const BPAttribute(this.displayNameEn, this.displayNameBn);

  final String displayNameEn;
  final String displayNameBn;

  static getDisplayName(BPAttribute attribute) {
    if (getStorage.read(PrefKey.keyIsEnglishLanguageSelected)) {
      return attribute.displayNameEn;
    } else {
      return attribute.displayNameBn;
    }
  }
}

enum PulseAttribute {
  PULSE_RATE;
}

enum SPO2Attribute {
  SPO2;
}

enum TemperatureAttribute {
  TEMP;
}

enum BmiAttribute {
  HEIGHT("Height", "উচ্চতা"),
  WEIGHT("Weight", "ওজন");

  const BmiAttribute(this.displayNameEn, this.displayNameBn);

  final String displayNameEn;
  final String displayNameBn;

  static getDisplayName(BmiAttribute attribute) {
    if (getStorage.read(PrefKey.keyIsEnglishLanguageSelected)) {
      return attribute.displayNameEn;
    } else {
      return attribute.displayNameBn;
    }
  }
}

enum GmpAttribute {
  HFA_HEIGHT("Height", "উচ্চতা"),
  WFA_WEIGHT("Weight", "ওজন");

  const GmpAttribute(this.displayNameEn, this.displayNameBn);

  final String displayNameEn;
  final String displayNameBn;

  static getDisplayName(BmiAttribute attribute) {
    if (getStorage.read(PrefKey.keyIsEnglishLanguageSelected)) {
      return attribute.displayNameEn;
    } else {
      return attribute.displayNameBn;
    }
  }
}

enum BmiUnit {
  CENTIMETER,
  FEET_INCH,
  KG,
  LB;
}

enum GmpUnit {
  CENTIMETER,
  FEET_INCH,
  KG,
  LB;
}

enum TemperatureUnit {
  FAHRENHEIT,
  CELSIUS;
}

enum BloodGlucoseAttribute {
  SUGAR;
}

enum GlucoseTag {
  RANDOM(9),
  FASTING(10),
  OGTT(11);

  const GlucoseTag(this.tagId);

  final int tagId;
}

class ECG {
  List<Ecgsymps>? ecgsymps;
  Ecgval? ecgval;

  ECG({this.ecgsymps, this.ecgval});

  ECG.fromJson(Map<String, dynamic> json) {
    if (json['ecgsymps'] != null) {
      ecgsymps = <Ecgsymps>[];
      json['ecgsymps'].forEach((v) {
        ecgsymps!.add(Ecgsymps.fromJson(v));
      });
    }
    ecgval =
    json['ecgval'] != null ? Ecgval.fromJson(json['ecgval']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (ecgsymps != null) {
      data['ecgsymps'] = ecgsymps!.map((v) => v.toJson()).toList();
    }
    if (ecgval != null) {
      data['ecgval'] = ecgval!.toJson();
    }
    return data;
  }
}

class Ecgval {
  int? breath;
  int? heartage;
  int? hrmax;
  int? hrmean;
  int? hrmin;
  int? hrv;
  String? mood;
  int? pbcnt;
  String? pns;
  String? pr;
  int? pressure;
  String? qrs;
  String? qt;
  String? qtc;
  String? sns;
  String? suspectedflag;

  Ecgval(
      {this.breath,
        this.heartage,
        this.hrmax,
        this.hrmean,
        this.hrmin,
        this.hrv,
        this.mood,
        this.pbcnt,
        this.pns,
        this.pr,
        this.pressure,
        this.qrs,
        this.qt,
        this.qtc,
        this.sns,
        this.suspectedflag});

  Ecgval.fromJson(Map<String, dynamic> json) {
    breath = json['breath'];
    heartage = json['heartage'];
    hrmax = json['hrmax'];
    hrmean = json['hrmean'];
    hrmin = json['hrmin'];
    hrv = json['hrv'];
    mood = json['mood'];
    pbcnt = json['pbcnt'];
    pns = json['pns'];
    pr = json['pr'];
    pressure = json['pressure'];
    qrs = json['qrs'];
    qt = json['qt'];
    qtc = json['qtc'];
    sns = json['sns'];
    suspectedflag = json['suspectedflag'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['breath'] = breath;
    data['heartage'] = heartage;
    data['hrmax'] = hrmax;
    data['hrmean'] = hrmean;
    data['hrmin'] = hrmin;
    data['hrv'] = hrv;
    data['mood'] = mood;
    data['pbcnt'] = pbcnt;
    data['pns'] = pns;
    data['pr'] = pr;
    data['pressure'] = pressure;
    data['qrs'] = qrs;
    data['qt'] = qt;
    data['qtc'] = qtc;
    data['sns'] = sns;
    data['suspectedflag'] = suspectedflag;
    return data;
  }
}

class Ecgsymps {
  String? name;
  String? sympNameBn;
  String? suggestion;
  String? suggestionBn;
  String? sympDesc;
  String? sympDescBn;
  String? colorCode;
  String? sympcode;

  Ecgsymps(
      {this.name,
      this.sympNameBn,
      this.suggestion,
      this.suggestionBn,
      this.sympDesc,
      this.sympDescBn,
      this.colorCode,
      this.sympcode});

  Ecgsymps.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    sympNameBn = json['symp_name_bn'];
    suggestion = json['suggestion'];
    suggestionBn = json['suggestion_bn'];
    sympDesc = json['symp_desc'];
    sympDescBn = json['symp_desc_bn'];
    colorCode = json['color_code'];
    sympcode = json['sympcode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['symp_name_bn'] = this.sympNameBn;
    data['suggestion'] = this.suggestion;
    data['suggestion_bn'] = this.suggestionBn;
    data['symp_desc'] = this.sympDesc;
    data['symp_desc_bn'] = this.sympDescBn;
    data['color_code'] = this.colorCode;
    data['sympcode'] = this.sympcode;
    return data;
  }
}
