import 'dart:ffi';

class UserDTO {
  String? username;
  String? phone;
  String? email;
  int? birthday;
  bool? hypertesive;
  bool? diabetic;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? createdById;
  int? updatedById;
  String? firstName;
  String? lastName;
  int? nidNumber;
  String? password;
  int? gender;
  String? role;
  List<int>? roles;
  int? bloodGroup;
  double? height;
  double? weight;
  Long? createdBy;

  UserDTO(
      {this.username,
        this.phone,
        this.email,
        this.birthday,
        this.hypertesive,
        this.diabetic,
        this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
        this.createdById,
        this.updatedById,
        this.firstName,
        this.lastName,
        this.nidNumber,
        this.password,
        this.gender,
        this.role,
        this.roles,
        this.bloodGroup,
        this.height,
        this.weight,
        this.createdBy});

  UserDTO.fromJson(Map<String, dynamic> json) {
    username = json['username'];
    phone = json['phone'];
    email = json['email'];
    birthday = json['birthday'];
    hypertesive = json['hypertesive'];
    diabetic = json['diabetic'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    nidNumber = json['nid_number'];
    password = json['password'];
    gender = json['gender'];
    role = json['role'];
    roles = json['roles'].cast<int>();
    bloodGroup = json['blood_group'];
    height =  json['height'] == null ? 0.0:json['height'].toDouble();
    weight =  json['weight'] == null ? 0.0:json['weight'].toDouble();
    createdBy = json['created_by'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['username'] = this.username;
    data['phone'] = this.phone;
    data['email'] = this.email;
    data['birthday'] = this.birthday;
    data['hypertesive'] = this.hypertesive;
    data['diabetic'] = this.diabetic;
    data['id'] = this.id;
    data['uuid'] = this.uuid;
    data['created_at'] = this.createdAt;
    data['last_updated'] = this.lastUpdated;
    data['created_by_id'] = this.createdById;
    data['updated_by_id'] = this.updatedById;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['nid_number'] = this.nidNumber;
    data['password'] = this.password;
    data['gender'] = this.gender;
    data['role'] = this.role;
    data['roles'] = this.roles;
    data['blood_group'] = this.bloodGroup;
    data['height'] = this.height;
    data['weight'] = this.weight;
    data['created_by'] = this.createdBy;
    return data;
  }
}