import '../../../../base/base_dto.dart';

class DoctorDTO extends BaseDTO {
  int? id;
  String? name;
  String? facilityName;
  int? userId;
  int? createdAt;
  String? uuid;
  bool? isSelected;

  DoctorDTO(this.id, this.name, this.facilityName, this.userId, this.createdAt,
      this.uuid,
      {this.isSelected = false});

  DoctorDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    facilityName = json['facility_name'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    uuid = json['uuid'];
    isSelected = json['is_selected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['facility_name'] = facilityName;
    data['user_id'] = userId;
    data['created_at'] = createdAt;
    data['uuid'] = uuid;
    data['is_selected'] = isSelected;
    return data;
  }

  static List<DoctorDTO> listFromJson(list) =>
      List<DoctorDTO>.from(list.map((x) => DoctorDTO.fromJson(x)));

  static int TYPE_ALL_ID = 0;
}
