import 'package:cmed_user_app_flutter/base/base_dto.dart';

class PrescriptionDTO extends BaseDTO{
  int? id;
  String? patientName;
  int? prescribeDate;

  PrescriptionDTO({this.id, this.patientName, this.prescribeDate});

  PrescriptionDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    patientName = json['patientName'];
    prescribeDate = json['prescribeDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['patientName'] = patientName;
    data['prescribeDate'] = prescribeDate;
    return data;
  }

  static List<PrescriptionDTO> listFromJson(list) =>
      List<PrescriptionDTO>.from(list.map((x) => PrescriptionDTO.fromJson(x)));
}