class DrugHistoryList {
  DrugHistoryList({
      this.medicineName, 
      this.strength, 
      this.type, 
      this.dar, 
      this.dosage, 
      this.durationTime, 
      this.durationUnit, 
      this.description,});

  DrugHistoryList.fromJson(dynamic json) {
    medicineName = json['medicineName'];
    strength = json['strength'];
    type = json['type'];
    dar = json['dar'];
    dosage = json['dosage'];
    durationTime = json['durationTime'];
    durationUnit = json['durationUnit'];
    description = json['description'];
  }
  String? medicineName;
  String? strength;
  String? type;
  String? dar;
  String? dosage;
  num? durationTime;
  String? durationUnit;
  String? description;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['medicineName'] = medicineName;
    map['strength'] = strength;
    map['type'] = type;
    map['dar'] = dar;
    map['dosage'] = dosage;
    map['durationTime'] = durationTime;
    map['durationUnit'] = durationUnit;
    map['description'] = description;
    return map;
  }

}