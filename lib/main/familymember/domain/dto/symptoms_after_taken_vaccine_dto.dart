class SymptomsAfterTakenVaccine{
  String? description;
  String? name;

  SymptomsAfterTakenVaccine.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['description'] = description;
    data['name'] = name;
    return data;
  }

  static List<SymptomsAfterTakenVaccine> listFromJson(list) =>
      List<SymptomsAfterTakenVaccine>.from(list.map((x) => SymptomsAfterTakenVaccine.fromJson(x)));
}