class Address {
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  String? address;
  int? divisionId;
  int? districtId;
  int? upazilaId;
  int? unionId;
  int? villageId;
  int? lat;
  int? lng;

  Address(
      {this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
        this.address,
        this.divisionId,
        this.districtId,
        this.upazilaId,
        this.unionId,
        this.villageId,
        this.lat,
        this.lng});

  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    address = json['address'];
    divisionId = json['division_id'];
    districtId = json['district_id'];
    upazilaId = json['upazila_id'];
    unionId = json['union_id'];
    villageId = json['village_id'];
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['address'] = address;
    data['division_id'] = divisionId;
    data['district_id'] = districtId;
    data['upazila_id'] = upazilaId;
    data['union_id'] = unionId;
    data['village_id'] = villageId;
    data['lat'] = lat;
    data['lng'] = lng;
    return data;
  }
  static List<Address> listFromJson(list) =>
      List<Address>.from(list.map((x) => Address.fromJson(x)));

}