class Surgeries {
  Surgeries({
      this.previousSurgery, 
      this.surgeryDate, 
      this.surgeryName,});

  Surgeries.fromJson(dynamic json) {
    previousSurgery = json['previousSurgery'];
    surgeryDate = json['surgeryDate'];
    surgeryName = json['surgeryName'];
  }
  bool? previousSurgery;
  num? surgeryDate;
  String? surgeryName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['previousSurgery'] = previousSurgery;
    map['surgeryDate'] = surgeryDate;
    map['surgeryName'] = surgeryName;
    return map;
  }

}