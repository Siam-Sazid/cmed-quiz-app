class Injuries {
  Injuries({
      this.previousInjury, 
      this.description, 
      this.injuryDate, 
      this.injuryTypes,});

  Injuries.fromJson(dynamic json) {
    previousInjury = json['previousInjury'];
    description = json['description'];
    injuryDate = json['injuryDate'];
    injuryTypes = json['injuryTypes'];
  }
  bool? previousInjury;
  String? description;
  num? injuryDate;
  String? injuryTypes;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['previousInjury'] = previousInjury;
    map['description'] = description;
    map['injuryDate'] = injuryDate;
    map['injuryTypes'] = injuryTypes;
    return map;
  }

}