class UserDTO {
  int? id;
  String? email;
  String? firstName;
  String? lastName;
  String? contactNumber;

  UserDTO(
      {this.id, this.email, this.firstName, this.lastName, this.contactNumber});

  UserDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    contactNumber = json['contactNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['email'] = email;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['contactNumber'] = contactNumber;
    return data;
  }
}