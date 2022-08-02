import '../../../../base/base_dto.dart';

class DoctorDTO extends BaseDTO {
  int? id;
  String? name;
  String? facilityName;
  int? userId;
  int? createdAt;
  String? uuid;


  DoctorDTO(
      this.id,
      this.name,
      this.facilityName,
      this.userId,
      this.createdAt,
      this.uuid);

  DoctorDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    facilityName = json['facility_name'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    uuid = json['uuid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['facility_name'] = facilityName;
    data['user_id'] = userId;
    data['created_at'] = createdAt;
    data['uuid'] = uuid;
    return data;
  }

  static List<DoctorDTO> listFromJson(list) =>
      List<DoctorDTO>.from(list.map((x) => DoctorDTO.fromJson(x)));
}