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

  LoggedUserDTO(
      {this.aud,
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
      this.username});

  LoggedUserDTO.fromJson(Map<String, dynamic> json) {
    aud = json['aud'].cast<String>();
    phone = json['phone'];
    userName = json['user_name'];
    scope = json['scope'].cast<String>();
    lastName = json['last_name'];
    id = json['id'];
    exp = json['exp'];
    firstName = json['first_name'];
    authorities = json['authorities'].cast<String>();
    jti = json['jti'];
    clientId = json['client_id'];
    username = json['username'];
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
    return data;
  }

  String getFullName() {
    return "$firstName ${lastName ?? ''} ";
  }
}
