import '../../../../base/base_dto.dart';

class MedicineDTO extends BaseDTO {
  String? manufacturerName;
  String? brandName;
  String? genericName;
  String? strength;
  String? dosageDescription;
  String? retailPrice;
  String? useFor;
  String? dar;
  bool? verified;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;


  MedicineDTO.fromJson(Map<String, dynamic> json) {
    manufacturerName = json['manufacturerName'];
    brandName = json['brandName'];
    genericName = json['genericName'];
    strength = json['strength'];
    dosageDescription = json['dosageDescription'];
    retailPrice = json['retailPrice'];
    useFor = json['useFor'];
    dar = json['dar'];
    verified = json['verified'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['manufacturerName'] = manufacturerName;
    data['brandName'] = brandName;
    data['genericName'] = genericName;
    data['strength'] = strength;
    data['dosageDescription'] = dosageDescription;
    data['retailPrice'] = retailPrice;
    data['useFor'] = useFor;
    data['dar'] = dar;
    data['verified'] = verified;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    return data;
  }

  static List<MedicineDTO> listFromJson(list) =>
      List<MedicineDTO>.from(list.map((x) => MedicineDTO.fromJson(x)));
}