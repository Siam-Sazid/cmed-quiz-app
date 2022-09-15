class Upazila {
  int? weight;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? createdById;
  int? updatedById;
  String? nameEn;
  String? nameBn;
  int? districtId;
  int? cityCorporationId;
  int? bbsCode;
  bool? isSelected;

  Upazila(
      {this.weight,
      this.isSelected,
      this.id,
      this.uuid,
      this.createdAt,
      this.lastUpdated,
      this.createdById,
      this.updatedById,
      this.nameEn,
      this.nameBn,
      this.districtId,
      this.cityCorporationId,
      this.bbsCode});

  Upazila.fromJson(Map<String, dynamic> json) {
    weight = json['weight'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    nameEn = json['name_en'];
    nameBn = json['name_bn'];
    districtId = json['district_id'];
    cityCorporationId = json['city_corporation_id'];
    bbsCode = json['bbs_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['weight'] = weight;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['created_by_id'] = createdById;
    data['updated_by_id'] = updatedById;
    data['name_en'] = nameEn;
    data['name_bn'] = nameBn;
    data['district_id'] = districtId;
    data['city_corporation_id'] = cityCorporationId;
    data['bbs_code'] = bbsCode;
    return data;
  }

  static List<Upazila> listFromJson(list) => List<Upazila>.from(list.map((x) => Upazila.fromJson(x)));
}
