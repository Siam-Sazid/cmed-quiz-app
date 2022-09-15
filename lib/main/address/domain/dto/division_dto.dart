class Division {
  int? weight;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? createdById;
  int? updatedById;
  String? nameEn;
  String? nameBn;
  int? bbsCode;
  int? countryId;
  bool? isSelected;

  Division(
      {this.weight,
        this.id,
        this.uuid,
        this.isSelected,
        this.createdAt,
        this.lastUpdated,
        this.createdById,
        this.updatedById,
        this.nameEn,
        this.nameBn,
        this.bbsCode,
        this.countryId});

  Division.fromJson(Map<String, dynamic> json) {
    weight = json['weight'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    nameEn = json['name_en'];
    nameBn = json['name_bn'];
    bbsCode = json['bbs_code'];
    countryId = json['country_id'];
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
    data['bbs_code'] = bbsCode;
    data['country_id'] = countryId;
    return data;
  }
  static List<Division> listFromJson(list) =>
      List<Division>.from(list.map((x) => Division.fromJson(x)));
}