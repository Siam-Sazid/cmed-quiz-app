import '../../../../base/base_dto.dart';

class PatientFamilyHistoryDTO extends BaseDTO {
  int? companyId;
  String? father;
  String? mother;
  String? others;
  int? prescriptionId;
  String? siblings;
  int? userId;
  String? uuid;

  PatientFamilyHistoryDTO.fromJson(Map<String, dynamic> json) {
    companyId = json['companyId'];
    father = json['father'];
    mother = json['mother'];
    others = json['others'];
    prescriptionId = json['prescriptionId'];
    siblings = json['siblings'];
    userId = json['userId'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['companyId'] = companyId;
    data['father'] = father;
    data['mother'] = mother;
    data['others'] = others;
    data['prescriptionId'] = prescriptionId;
    data['siblings'] = siblings;
    data['userId'] = userId;
    data['uuid'] = uuid;
    return data;
  }

  static List<PatientFamilyHistoryDTO> listFromJson(list) =>
      List<PatientFamilyHistoryDTO>.from(list.map((x) => PatientFamilyHistoryDTO.fromJson(x)));
}