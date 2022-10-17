import '../../../../base/base_dto.dart';

class LabTestDTO extends BaseDTO {
  int? id;
  String? name;
  int? createdAt;
  String? uuid;
  bool? isSelected;


  LabTestDTO(
      this.id,
      this.name,
      this.createdAt,
      this.uuid,
  {this.isSelected = false});

  LabTestDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    createdAt = json['created_at'];
    uuid = json['uuid'];
    isSelected = json['is_selected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['created_at'] = createdAt;
    data['uuid'] = uuid;
    data['is_selected'] = isSelected;
    return data;
  }

  static List<LabTestDTO> listFromJson(list) =>
      List<LabTestDTO>.from(list.map((x) => LabTestDTO.fromJson(x)));

  static int TYPE_ALL_ID = 0;
}