class Comorbidity {
  Comorbidity({
      this.name, 
      this.verified, 
      this.id, 
      this.uuid, 
      this.createdAt, 
      this.lastUpdated,});

  Comorbidity.fromJson(dynamic json) {
    name = json['name'];
    verified = json['verified'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
  }
  String? name;
  bool? verified;
  num? id;
  String? uuid;
  num? createdAt;
  num? lastUpdated;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['verified'] = verified;
    map['id'] = id;
    map['uuid'] = uuid;
    map['created_at'] = createdAt;
    map['last_updated'] = lastUpdated;
    return map;
  }

}