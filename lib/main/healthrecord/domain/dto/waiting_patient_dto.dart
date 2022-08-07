class WaitingPatientDTO {
  String? address;
  int? billAmount;
  String? billNo;
  String? cancellationReason;
  int? cancelledOnDate;
  String? disease;
  String? doctorName;
  String? doctorPhone;
  int? facilityId;
  String? facilityName;
  int? gender;
  String? investigationIds;
  String? investigationTypeIds;
  String? investigationTypes;
  String? investigations;
  String? labReportName;
  String? labReportUrl;
  String? memberOrganizationName;
  String? officeId;
  int? organizationId;
  String? organizationName;
  String? otherCancellationReason;
  int? parentFacilityId;
  String? parentFacilityName;
  int? parentReferId;
  String? parentReferredByPhone;
  int? patientId;
  String? patientName;
  String? phone;
  int? prescriptionDate;
  String? reason;
  int? receivedOnDate;
  int? referDate;
  int? referId;
  String? referTo;
  String? referredBy;
  String? referredByPhone;
  String? referredInFavorOf;
  int? releasedOnDate;
  String? status;
  String? testName;
  String? testTypeName;
  String? updatedBy;
  String? updatedByPhone;

  WaitingPatientDTO(
      {this.address,
        this.billAmount,
        this.billNo,
        this.cancellationReason,
        this.cancelledOnDate,
        this.disease,
        this.doctorName,
        this.doctorPhone,
        this.facilityId,
        this.facilityName,
        this.gender,
        this.investigationIds,
        this.investigationTypeIds,
        this.investigationTypes,
        this.investigations,
        this.labReportName,
        this.labReportUrl,
        this.memberOrganizationName,
        this.officeId,
        this.organizationId,
        this.organizationName,
        this.otherCancellationReason,
        this.parentFacilityId,
        this.parentFacilityName,
        this.parentReferId,
        this.parentReferredByPhone,
        this.patientId,
        this.patientName,
        this.phone,
        this.prescriptionDate,
        this.reason,
        this.receivedOnDate,
        this.referDate,
        this.referId,
        this.referTo,
        this.referredBy,
        this.referredByPhone,
        this.referredInFavorOf,
        this.releasedOnDate,
        this.status,
        this.testName,
        this.testTypeName,
        this.updatedBy,
        this.updatedByPhone});

  WaitingPatientDTO.fromJson(Map<String, dynamic> json) {
    address = json['address'];
    billAmount = json['billAmount'];
    billNo = json['billNo'];
    cancellationReason = json['cancellationReason'];
    cancelledOnDate = json['cancelledOnDate'];
    disease = json['disease'];
    doctorName = json['doctorName'];
    doctorPhone = json['doctorPhone'];
    facilityId = json['facilityId'];
    facilityName = json['facilityName'];
    gender = json['gender'];
    investigationIds = json['investigationIds'];
    investigationTypeIds = json['investigationTypeIds'];
    investigationTypes = json['investigationTypes'];
    investigations = json['investigations'];
    labReportName = json['labReportName'];
    labReportUrl = json['labReportUrl'];
    memberOrganizationName = json['memberOrganizationName'];
    officeId = json['officeId'];
    organizationId = json['organizationId'];
    organizationName = json['organizationName'];
    otherCancellationReason = json['otherCancellationReason'];
    parentFacilityId = json['parentFacilityId'];
    parentFacilityName = json['parentFacilityName'];
    parentReferId = json['parentReferId'];
    parentReferredByPhone = json['parentReferredByPhone'];
    patientId = json['patientId'];
    patientName = json['patientName'];
    phone = json['phone'];
    prescriptionDate = json['prescriptionDate'];
    reason = json['reason'];
    receivedOnDate = json['receivedOnDate'];
    referDate = json['referDate'];
    referId = json['referId'];
    referTo = json['referTo'];
    referredBy = json['referredBy'];
    referredByPhone = json['referredByPhone'];
    referredInFavorOf = json['referredInFavorOf'];
    releasedOnDate = json['releasedOnDate'];
    status = json['status'];
    testName = json['testName'];
    testTypeName = json['testTypeName'];
    updatedBy = json['updatedBy'];
    updatedByPhone = json['updatedByPhone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['address'] = address;
    data['billAmount'] = billAmount;
    data['billNo'] = billNo;
    data['cancellationReason'] = cancellationReason;
    data['cancelledOnDate'] = cancelledOnDate;
    data['disease'] = disease;
    data['doctorName'] = doctorName;
    data['doctorPhone'] = doctorPhone;
    data['facilityId'] = facilityId;
    data['facilityName'] = facilityName;
    data['gender'] = gender;
    data['investigationIds'] = investigationIds;
    data['investigationTypeIds'] = investigationTypeIds;
    data['investigationTypes'] = investigationTypes;
    data['investigations'] = investigations;
    data['labReportName'] = labReportName;
    data['labReportUrl'] = labReportUrl;
    data['memberOrganizationName'] = memberOrganizationName;
    data['officeId'] = officeId;
    data['organizationId'] = organizationId;
    data['organizationName'] = organizationName;
    data['otherCancellationReason'] = otherCancellationReason;
    data['parentFacilityId'] = parentFacilityId;
    data['parentFacilityName'] = parentFacilityName;
    data['parentReferId'] = parentReferId;
    data['parentReferredByPhone'] = parentReferredByPhone;
    data['patientId'] = patientId;
    data['patientName'] = patientName;
    data['phone'] = phone;
    data['prescriptionDate'] = prescriptionDate;
    data['reason'] = reason;
    data['receivedOnDate'] = receivedOnDate;
    data['referDate'] = referDate;
    data['referId'] = referId;
    data['referTo'] = referTo;
    data['referredBy'] = referredBy;
    data['referredByPhone'] = referredByPhone;
    data['referredInFavorOf'] = referredInFavorOf;
    data['releasedOnDate'] = releasedOnDate;
    data['status'] = status;
    data['testName'] = testName;
    data['testTypeName'] = testTypeName;
    data['updatedBy'] = updatedBy;
    data['updatedByPhone'] = updatedByPhone;
    return data;
  }

  static List<WaitingPatientDTO> listFromJson(list) =>
      List<WaitingPatientDTO>.from(list.map((x) => WaitingPatientDTO.fromJson(x)));
}