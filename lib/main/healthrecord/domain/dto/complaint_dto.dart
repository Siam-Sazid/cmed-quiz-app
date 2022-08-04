import '../../../../base/base_dto.dart';

class ComplaintDTO extends BaseDTO {
  int? prescriptionId;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  ComplaintDTO? complains;

  ComplaintDTO.fromJson(Map<String, dynamic> json) {
    prescriptionId = json['prescriptionId'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    complains = json['complains'] != null
        ? ComplaintDTO.fromJson(json['complains'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['prescriptionId'] = prescriptionId;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    if (complains != null) {
      data['complains'] = complains!.toJson();
    }
    return data;
  }

  static List<ComplaintDTO> listFromJson(list) =>
      List<ComplaintDTO>.from(list.map((x) => ComplaintDTO.fromJson(x)));
}