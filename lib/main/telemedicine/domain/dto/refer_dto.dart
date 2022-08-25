import 'package:cmed_user_app_flutter/base/base_dto.dart';

class ReferDTO extends BaseDTO {
  String? uuid;
  int?facilityId;
  int? userId;
  String? referTo;
  String? disease;
  String? reason;
  String? referStatus;
  String? referDate;

  ReferDTO(
      {this.uuid,
      this.facilityId,
      this.userId,
      this.referTo,
      this.disease,
      this.reason,
      this.referStatus,
      this.referDate});

  ReferDTO.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    facilityId = json['facilityId'];
    userId = json['userId'];
    referTo = json['referTo'];
    disease = json['disease'];
    reason = json['reason'];
    referStatus = json['referStatus'];
    referDate = json['referDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['uuid'] = uuid;
    data['facilityId'] = facilityId;
    data['userId'] = userId;
    data['referTo'] = referTo;
    data['disease'] = disease;
    data['reason'] = reason;
    data['referStatus'] = referStatus;
    data['referDate'] = referDate;
    return data;
  }
}
