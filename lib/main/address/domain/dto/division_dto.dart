class Division {
  int? weight;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  String? nameEn;
  String? nameBn;
  int? bbsCode;
  int? countryId;

  Division(
      {this.weight,
        this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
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
    data['name_en'] = nameEn;
    data['name_bn'] = nameBn;
    data['bbs_code'] = bbsCode;
    data['country_id'] = countryId;
    return data;
  }
  
  static List<Division> listFromJson(list) =>
      List<Division>.from(list.map((x) => Division.fromJson(x)));
}