import '../../../../base/base_dto.dart';

class PatientPersonalHistoryDTO extends BaseDTO {
  String? activityLevel;
  bool? alcohol;
  String? alcoholDescriptions;
  int? alcoholDurationTime;
  String? alcoholDurationUnit;
  int? companyId;
  String? foodPreference;
  String? other;
  int? prescriptionId;
  bool? smoking;
  String? smokingDescriptions;
  int? smokingDurationTime;
  String? smokingDurationUnit;
  int? userId;
  String? uuid;


  PatientPersonalHistoryDTO.fromJson(Map<String, dynamic> json) {
    activityLevel = json['activityLevel'];
    alcohol = json['alcohol'];
    alcoholDescriptions = json['alcoholDescriptions'];
    alcoholDurationTime = json['alcoholDurationTime'];
    alcoholDurationUnit = json['alcoholDurationUnit'];
    companyId = json['companyId'];
    foodPreference = json['foodPreference'];
    other = json['other'];
    prescriptionId = json['prescriptionId'];
    smoking = json['smoking'];
    smokingDescriptions = json['smokingDescriptions'];
    smokingDurationTime = json['smokingDurationTime'];
    smokingDurationUnit = json['smokingDurationUnit'];
    userId = json['userId'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['activityLevel'] = activityLevel;
    data['alcohol'] = alcohol;
    data['alcoholDescriptions'] = alcoholDescriptions;
    data['alcoholDurationTime'] = alcoholDurationTime;
    data['alcoholDurationUnit'] = alcoholDurationUnit;
    data['companyId'] = companyId;
    data['foodPreference'] = foodPreference;
    data['other'] = other;
    data['prescriptionId'] = prescriptionId;
    data['smoking'] = smoking;
    data['smokingDescriptions'] = smokingDescriptions;
    data['smokingDurationTime'] = smokingDurationTime;
    data['smokingDurationUnit'] = smokingDurationUnit;
    data['userId'] = userId;
    data['uuid'] = uuid;
    return data;
  }

  static List<PatientPersonalHistoryDTO> listFromJson(list) =>
      List<PatientPersonalHistoryDTO>.from(list.map((x) => PatientPersonalHistoryDTO.fromJson(x)));
}