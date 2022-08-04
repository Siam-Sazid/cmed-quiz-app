import '../../../../base/base_dto.dart';

class PatientAllergicHistoryDTO extends BaseDTO {
  int? companyId;
  bool? dust;
  bool? food;
  String? foodTypeNames;
  bool? medicine;
  String? medicineTypeNames;
  bool? mites;
  String? other;
  bool? pollen;
  int? prescriptionId;
  int? userId;
  String? uuid;

  PatientAllergicHistoryDTO.fromJson(Map<String, dynamic> json) {
    companyId = json['companyId'];
    dust = json['dust'];
    food = json['food'];
    foodTypeNames = json['foodTypeNames'];
    medicine = json['medicine'];
    medicineTypeNames = json['medicineTypeNames'];
    mites = json['mites'];
    other = json['other'];
    pollen = json['pollen'];
    prescriptionId = json['prescriptionId'];
    userId = json['userId'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['companyId'] = companyId;
    data['dust'] = dust;
    data['food'] = food;
    data['foodTypeNames'] = foodTypeNames;
    data['medicine'] = medicine;
    data['medicineTypeNames'] = medicineTypeNames;
    data['mites'] = mites;
    data['other'] = other;
    data['pollen'] = pollen;
    data['prescriptionId'] = prescriptionId;
    data['userId'] = userId;
    data['uuid'] = uuid;
    return data;
  }

  static List<PatientAllergicHistoryDTO> listFromJson(list) =>
      List<PatientAllergicHistoryDTO>.from(list.map((x) => PatientAllergicHistoryDTO.fromJson(x)));
}