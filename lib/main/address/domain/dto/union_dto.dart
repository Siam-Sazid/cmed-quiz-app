class Union {
  int? weight;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  String? nameEn;
  String? nameBn;
  int? upazilaId;
  int? municipalityId;
  int? bbsCode;

  Union(
      {this.weight,
        this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
        this.nameEn,
        this.nameBn,
        this.upazilaId,
        this.municipalityId,
        this.bbsCode});

  Union.fromJson(Map<String, dynamic> json) {
    weight = json['weight'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    nameEn = json['name_en'];
    nameBn = json['name_bn'];
    upazilaId = json['upazila_id'];
    municipalityId = json['municipality_id'];
    bbsCode = json['bbs_code'];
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
    data['upazila_id'] = upazilaId;
    data['municipality_id'] = municipalityId;
    data['bbs_code'] = bbsCode;
    return data;
  }

  static List<Union> listFromJson(list) =>
      List<Union>.from(list.map((x) => Union.fromJson(x)));
}