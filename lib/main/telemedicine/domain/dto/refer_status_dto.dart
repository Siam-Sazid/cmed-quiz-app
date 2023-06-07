class ReferStatusDto {
  ReferStatusDto({
      this.status, 
      this.code, 
      this.data,});

  ReferStatusDto.fromJson(dynamic json) {
    status = json['status'];
    code = json['code'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  String? status;
  String? code;
  Data? data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['code'] = code;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }

}

class Data {
  Data({
      this.appNames, 
      this.billAmount, 
      this.billNo, 
      this.callType, 
      this.cancellationReason, 
      this.cancelledOnDate, 
      this.description, 
      this.discountPercentage, 
      this.disease, 
      this.doctorId, 
      this.facilityId, 
      this.id, 
      this.investigationIds, 
      this.investigationTypeIds, 
      this.medicalInvestigations, 
      this.meetingLink, 
      this.otherCancellationReason, 
      this.parentReferId, 
      this.path, 
      this.paymentId, 
      this.prescriptionId, 
      this.reason, 
      this.receivedOnDate, 
      this.referDate, 
      this.referStatus, 
      this.referTo, 
      this.releasedOnDate, 
      this.userId, 
      this.uuid,});

  Data.fromJson(dynamic json) {
    appNames = json['appNames'];
    billAmount = json['billAmount'];
    billNo = json['billNo'];
    callType = json['call_type'];
    cancellationReason = json['cancellationReason'];
    cancelledOnDate = json['cancelledOnDate'];
    description = json['description'];
    discountPercentage = json['discountPercentage'];
    disease = json['disease'];
    doctorId = json['doctorId'];
    facilityId = json['facilityId'];
    id = json['id'];
    investigationIds = json['investigationIds'] != null ? json['investigationIds'].cast<num>() : [];
    investigationTypeIds = json['investigationTypeIds'] != null ? json['investigationTypeIds'].cast<num>() : [];
    if (json['medicalInvestigations'] != null) {
      medicalInvestigations = [];
      json['medicalInvestigations'].forEach((v) {
        medicalInvestigations?.add(MedicalInvestigations.fromJson(v));
      });
    }
    meetingLink = json['meeting_link'];
    otherCancellationReason = json['otherCancellationReason'];
    parentReferId = json['parentReferId'];
    path = json['path'];
    paymentId = json['paymentId'];
    prescriptionId = json['prescriptionId'];
    reason = json['reason'];
    receivedOnDate = json['receivedOnDate'];
    referDate = json['referDate'];
    referStatus = json['referStatus'];
    referTo = json['referTo'];
    releasedOnDate = json['releasedOnDate'];
    userId = json['userId'];
    uuid = json['uuid'];
  }
  String? appNames;
  num? billAmount;
  num? billNo;
  String? callType;
  String? cancellationReason;
  num? cancelledOnDate;
  String? description;
  String? discountPercentage;
  String? disease;
  num? doctorId;
  num? facilityId;
  num? id;
  List<num>? investigationIds;
  List<num>? investigationTypeIds;
  List<MedicalInvestigations>? medicalInvestigations;
  String? meetingLink;
  String? otherCancellationReason;
  num? parentReferId;
  String? path;
  String? paymentId;
  num? prescriptionId;
  String? reason;
  num? receivedOnDate;
  num? referDate;
  String? referStatus;
  String? referTo;
  num? releasedOnDate;
  num? userId;
  String? uuid;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['appNames'] = appNames;
    map['billAmount'] = billAmount;
    map['billNo'] = billNo;
    map['call_type'] = callType;
    map['cancellationReason'] = cancellationReason;
    map['cancelledOnDate'] = cancelledOnDate;
    map['description'] = description;
    map['discountPercentage'] = discountPercentage;
    map['disease'] = disease;
    map['doctorId'] = doctorId;
    map['facilityId'] = facilityId;
    map['id'] = id;
    map['investigationIds'] = investigationIds;
    map['investigationTypeIds'] = investigationTypeIds;
    if (medicalInvestigations != null) {
      map['medicalInvestigations'] = medicalInvestigations?.map((v) => v.toJson()).toList();
    }
    map['meeting_link'] = meetingLink;
    map['otherCancellationReason'] = otherCancellationReason;
    map['parentReferId'] = parentReferId;
    map['path'] = path;
    map['paymentId'] = paymentId;
    map['prescriptionId'] = prescriptionId;
    map['reason'] = reason;
    map['receivedOnDate'] = receivedOnDate;
    map['referDate'] = referDate;
    map['referStatus'] = referStatus;
    map['referTo'] = referTo;
    map['releasedOnDate'] = releasedOnDate;
    map['userId'] = userId;
    map['uuid'] = uuid;
    return map;
  }

}

class MedicalInvestigations {
  MedicalInvestigations({
      this.id, 
      this.investigationId, 
      this.uuid,});

  MedicalInvestigations.fromJson(dynamic json) {
    id = json['id'];
    investigationId = json['investigationId'];
    uuid = json['uuid'];
  }
  num? id;
  num? investigationId;
  String? uuid;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['investigationId'] = investigationId;
    map['uuid'] = uuid;
    return map;
  }

}