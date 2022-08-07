class MedicalInvestigationDTO {
  int? id;
  int? investigationId;
  String? uuid;

  MedicalInvestigationDTO({this.id, this.investigationId, this.uuid});

  MedicalInvestigationDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    investigationId = json['investigationId'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['investigationId'] = investigationId;
    data['uuid'] = uuid;
    return data;
  }

  static List<MedicalInvestigationDTO> listFromJson(list) =>
      List<MedicalInvestigationDTO>.from(list.map((x) => MedicalInvestigationDTO.fromJson(x)));
}