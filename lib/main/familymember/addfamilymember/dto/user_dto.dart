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
  String? nidNumber;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['username'] = username;
    data['phone'] = phone;
    data['email'] = email;
    data['birthday'] = birthday;
    data['hypertesive'] = hypertesive;
    data['diabetic'] = diabetic;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['created_by_id'] = createdById;
    data['updated_by_id'] = updatedById;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['nid_number'] = nidNumber;
    data['password'] = password;
    data['gender'] = gender;
    data['role'] = role;
    data['roles'] = roles;
    data['blood_group'] = bloodGroup;
    data['height'] = height;
    data['weight'] = weight;
    data['created_by'] = createdBy;
    return data;
  }
}