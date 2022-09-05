class ForgotPasswordOTPResponse {
  String? timer;

  ForgotPasswordOTPResponse({this.timer});

  ForgotPasswordOTPResponse.fromJson(Map<String, dynamic> json) {
    timer = json['timer'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['timer'] = timer;
    return data;
  }
}
