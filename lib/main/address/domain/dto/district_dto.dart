class District {
  int? weight;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  String? nameEn;
  String? nameBn;
  int? divisionId;
  int? bbsCode;
  int? divisionBbsCode;

  District(
      {this.weight,
        this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
        this.nameEn,
        this.nameBn,
        this.divisionId,
        this.bbsCode,
        this.divisionBbsCode});

  District.fromJson(Map<String, dynamic> json) {
    weight = json['weight'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    nameEn = json['name_en'];
    nameBn = json['name_bn'];
    divisionId = json['division_id'];
    bbsCode = json['bbs_code'];
    divisionBbsCode = json['division_bbs_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['weight'] = weight;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['name_en'] = nameEn;
    data['name_bn'] = nameBn;
    data['division_id'] = divisionId;
    data['bbs_code'] = bbsCode;
    data['division_bbs_code'] = divisionBbsCode;
    return data;
  }

  static List<District> listFromJson(list) =>
      List<District>.from(list.map((x) => District.fromJson(x)));
}