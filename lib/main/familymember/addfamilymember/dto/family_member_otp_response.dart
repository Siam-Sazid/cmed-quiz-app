class FamilyMemberOTPResponse{
  int? householdId;
  String? verificationCode;
  int? validUntil;

  FamilyMemberOTPResponse({this.householdId, this.verificationCode, this.validUntil});

  FamilyMemberOTPResponse.fromJson(Map<String, dynamic> json) {
    householdId = json['household_id'];
    verificationCode = json['verification_code'];
    validUntil = json['valid_until'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['household_id'] = householdId;
    data['verification_code'] = verificationCode;
    data['valid_until'] = validUntil;
    return data;
  }
}