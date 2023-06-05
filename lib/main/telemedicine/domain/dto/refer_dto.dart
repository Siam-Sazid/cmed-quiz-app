import 'package:cmed_user_app_flutter/base/base_dto.dart';

class ReferDTO extends BaseDTO {
  String? uuid;
  int? facilityId;
  int? createdById;
  int? userId;
  String? referTo;
  String? disease;
  String? reason;
  String? referStatus;
  String? appName;
  int? referDate;
  String? callType;
  String? meetingLink;

  ReferDTO(
      {this.uuid,
      this.facilityId,
      this.createdById,
      this.userId,
      this.referTo,
      this.disease,
      this.reason,
      this.referStatus,
        this.appName,
      this.referDate,
        this.callType,
        this.meetingLink });

  ReferDTO.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    facilityId = json['facilityId'];
    createdById = json['created_by_id'];
    userId = json['userId'];
    referTo = json['referTo'];
    appName = json['appNames'];
    disease = json['disease'];
    reason = json['reason'];
    referStatus = json['referStatus'];
    referDate = json['referDate'];
    callType = json['call_type'];
    meetingLink = json['meeting_link'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['uuid'] = uuid;
    data['facilityId'] = facilityId;
    data['created_by_id'] = createdById;
    data['userId'] = userId;
    data['referTo'] = referTo;
    data['appNames'] = appName;
    data['disease'] = disease;
    data['reason'] = reason;
    data['referStatus'] = referStatus;
    data['referDate'] = referDate;
    data['call_type'] = callType;
    data['meeting_link'] = meetingLink;
    return data;
  }

  static List<ReferDTO> listFromJson(list) =>
      List<ReferDTO>.from(list.map((x) => ReferDTO.fromJson(x)));
}
