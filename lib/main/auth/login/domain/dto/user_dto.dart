import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';

class LoggedUserDTO {
  List<String>? aud;
  String? phone;
  String? userName;
  List<String>? scope;
  String? lastName;
  int? id;
  int? exp;
  String? firstName;
  List<String>? authorities;
  String? jti;
  String? clientId;
  String? username;
  UserProfile? loggedUserProfile;

  LoggedUserDTO({this.aud,
    this.phone,
    this.userName,
    this.scope,
    this.lastName,
    this.id,
    this.exp,
    this.firstName,
    this.authorities,
    this.jti,
    this.clientId,
    this.username,
    this.loggedUserProfile});

  LoggedUserDTO.fromJson(Map<String, dynamic> json) {
    if (json['aud'] != null) {
      aud = json['aud'].cast<String>();
    }
    phone = json['phone'];
    userName = json['user_name'];
    if (json['scope'] != null) {
      scope = json['scope'].cast<String>();
    }

    lastName = json['last_name'];
    id = json['id'];
    exp = json['exp'];
    firstName = json['first_name'];
    authorities = json['authorities'] != null
        ? json['authorities'].cast<String>()
        : [];
    jti = json['jti'];
    clientId = json['client_id'];
    username = json['username'];
    loggedUserProfile = json['user_profile'] != null
        ? UserProfile.fromJson(json['user_profile'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['aud'] = aud;
    data['phone'] = phone;
    data['user_name'] = userName;
    data['scope'] = scope;
    data['last_name'] = lastName;
    data['id'] = id;
    data['exp'] = exp;
    data['first_name'] = firstName;
    data['authorities'] = authorities;
    data['jti'] = jti;
    data['client_id'] = clientId;
    data['username'] = username;
    data['user_profile'] = loggedUserProfile?.toJson();
    return data;
  }

  String getFullName() {
    return "$firstName ${lastName ?? ''} ";
  }
}
