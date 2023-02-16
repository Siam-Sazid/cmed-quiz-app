class PatientAllergicHistory {
  PatientAllergicHistory({
      this.food, 
      this.foodTypeNames, 
      this.medicine, 
      this.medicineTypeNames, 
      this.pollen, 
      this.dust, 
      this.mites, 
      this.other, 
      this.userId,});

  PatientAllergicHistory.fromJson(dynamic json) {
    food = json['food'];
    foodTypeNames = json['foodTypeNames'];
    medicine = json['medicine'];
    medicineTypeNames = json['medicineTypeNames'];
    pollen = json['pollen'];
    dust = json['dust'];
    mites = json['mites'];
    other = json['other'];
    userId = json['userId'];
  }
  bool? food;
  String? foodTypeNames;
  bool? medicine;
  String? medicineTypeNames;
  bool? pollen;
  bool? dust;
  bool? mites;
  String? other;
  num? userId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['food'] = food;
    map['foodTypeNames'] = foodTypeNames;
    map['medicine'] = medicine;
    map['medicineTypeNames'] = medicineTypeNames;
    map['pollen'] = pollen;
    map['dust'] = dust;
    map['mites'] = mites;
    map['other'] = other;
    map['userId'] = userId;
    return map;
  }

}