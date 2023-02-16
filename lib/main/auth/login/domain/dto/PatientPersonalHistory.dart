class PatientPersonalHistory {
  PatientPersonalHistory({
      this.activityLevel, 
      this.alcohol, 
      this.alcoholDescriptions, 
      this.alcoholDurationTime, 
      this.alcoholDurationUnit, 
      this.foodPreference, 
      this.other, 
      this.userId, 
      this.smoking, 
      this.smokingDescriptions, 
      this.smokingDurationTime, 
      this.smokingDurationUnit,});

  PatientPersonalHistory.fromJson(dynamic json) {
    activityLevel = json['activityLevel'];
    alcohol = json['alcohol'];
    alcoholDescriptions = json['alcoholDescriptions'];
    alcoholDurationTime = json['alcoholDurationTime'];
    alcoholDurationUnit = json['alcoholDurationUnit'];
    foodPreference = json['foodPreference'];
    other = json['other'];
    userId = json['userId'];
    smoking = json['smoking'];
    smokingDescriptions = json['smokingDescriptions'];
    smokingDurationTime = json['smokingDurationTime'];
    smokingDurationUnit = json['smokingDurationUnit'];
  }
  String? activityLevel;
  bool? alcohol;
  String? alcoholDescriptions;
  num? alcoholDurationTime;
  String? alcoholDurationUnit;
  String? foodPreference;
  String? other;
  num? userId;
  bool? smoking;
  String? smokingDescriptions;
  num? smokingDurationTime;
  String? smokingDurationUnit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['activityLevel'] = activityLevel;
    map['alcohol'] = alcohol;
    map['alcoholDescriptions'] = alcoholDescriptions;
    map['alcoholDurationTime'] = alcoholDurationTime;
    map['alcoholDurationUnit'] = alcoholDurationUnit;
    map['foodPreference'] = foodPreference;
    map['other'] = other;
    map['userId'] = userId;
    map['smoking'] = smoking;
    map['smokingDescriptions'] = smokingDescriptions;
    map['smokingDurationTime'] = smokingDurationTime;
    map['smokingDurationUnit'] = smokingDurationUnit;
    return map;
  }

}