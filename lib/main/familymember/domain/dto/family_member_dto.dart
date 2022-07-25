class FamilyMember{
  int? id;
  String? name;
  String? contactNumber;
  String? age;
  String? relation;

  FamilyMember({this.id, this.name, this.contactNumber,this.age,this.relation});

  FamilyMember.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    contactNumber = json['contactNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['contactNumber'] = contactNumber;
    return data;
  }

  static List<FamilyMember> listFromJson(list) =>
      List<FamilyMember>.from(list.map((x) => FamilyMember.fromJson(x)));
}