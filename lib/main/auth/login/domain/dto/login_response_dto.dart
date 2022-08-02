class LoginResponseDTO {
  String? accessToken;
  int? expiresIn;
  String? refreshToken;
  String? tokenType;

  LoginResponseDTO(
      {this.accessToken, this.expiresIn, this.refreshToken, this.tokenType});

  LoginResponseDTO.fromJson(Map<String, dynamic> json) {
    accessToken = json['access_token'];
    expiresIn = json['expires_in'];
    refreshToken = json['refresh_token'];
    tokenType = json['token_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['access_token'] = accessToken;
    data['expires_in'] = expiresIn;
    data['refresh_token'] = refreshToken;
    data['token_type'] = tokenType;
    return data;
  }
}