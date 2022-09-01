import 'package:cmed_user_app_flutter/base/base_dto.dart';

class MasterDataDTO extends BaseDTO {
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  String? labelEn;
  String? labelBn;
  int? type;
  int? value;
  int? gender;
  bool? isSelected;

  MasterDataDTO(
      {this.id,
      this.uuid,
      this.createdAt,
      this.lastUpdated,
      this.labelEn,
      this.labelBn,
      this.type,
      this.value,
      this.gender,
      this.isSelected});

  MasterDataDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    labelEn = json['label_en'];
    labelBn = json['label_bn'];
    type = json['type'];
    value = json['value'];
    gender = json['gender'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['label_en'] = labelEn;
    data['label_bn'] = labelBn;
    data['type'] = type;
    data['value'] = value;
    data['gender'] = gender;
    return data;
  }

  static List<MasterDataDTO> listFromJson(list) =>
      List<MasterDataDTO>.from(list.map((x) => MasterDataDTO.fromJson(x)));
}
