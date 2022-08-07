import 'medical_investigation_dto.dart';

class ReferralDTO {
  int? userId;
  String? userUUID;
  String? patientName;
  String? patientPhone;
  int? patientGender;
  int? patientDateOfBirth;
  String? description;
  String? billNo;
  double? billAmount;
  int? referDate;
  int? receivedOnDate;
  int? releasedOnDate;
  int? cancelledOnDate;
  String? disease;
  String? referTo;
  String? reason;
  String? path;
  int? parentReferId;
  int? createdBy;
  int? facilityId;
  String? facilityName;
  String? facilityTypeCode;
  int? doctorId;
  String? doctorUuId;
  String? doctorName;
  String? doctorPhone;
  int? doctorDateOfBirth;
  int? prescriptionId;
  String? referStatus;
  String? appNames;
  String? cancellationReason;
  String? otherCancellationReason;
  List<int>? investigationTypeIds;
  List<int>? investigationIds;
  // Null? investigations;
  // Null? investigationTypes;
  List<MedicalInvestigationDTO>? medicalInvestigations;
  String? discountPercentage;
  int? companyId;
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;

  ReferralDTO(
      {this.userId,
        this.userUUID,
        this.patientName,
        this.patientPhone,
        this.patientGender,
        this.patientDateOfBirth,
        this.description,
        this.billNo,
        this.billAmount,
        this.referDate,
        this.receivedOnDate,
        this.releasedOnDate,
        this.cancelledOnDate,
        this.disease,
        this.referTo,
        this.reason,
        this.path,
        this.parentReferId,
        this.createdBy,
        this.facilityId,
        this.facilityName,
        this.facilityTypeCode,
        this.doctorId,
        this.doctorUuId,
        this.doctorName,
        this.doctorPhone,
        this.doctorDateOfBirth,
        this.prescriptionId,
        this.referStatus,
        this.appNames,
        this.cancellationReason,
        this.otherCancellationReason,
        this.investigationTypeIds,
        this.investigationIds,
        // this.investigations,
        // this.investigationTypes,
        this.medicalInvestigations,
        this.discountPercentage,
        this.companyId,
        this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated});

  ReferralDTO.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    userUUID = json['userUUID'];
    patientName = json['patientName'];
    patientPhone = json['patientPhone'];
    patientGender = json['patientGender'];
    patientDateOfBirth = json['patientDateOfBirth'];
    description = json['description'];
    billNo = json['billNo'];
    billAmount = json['billAmount'];
    referDate = json['referDate'];
    receivedOnDate = json['receivedOnDate'];
    releasedOnDate = json['releasedOnDate'];
    cancelledOnDate = json['cancelledOnDate'];
    disease = json['disease'];
    referTo = json['referTo'];
    reason = json['reason'];
    path = json['path'];
    parentReferId = json['parentReferId'];
    createdBy = json['createdBy'];
    facilityId = json['facilityId'];
    facilityName = json['facilityName'];
    facilityTypeCode = json['facilityTypeCode'];
    doctorId = json['doctorId'];
    doctorUuId = json['doctorUuId'];
    doctorName = json['doctorName'];
    doctorPhone = json['doctorPhone'];
    doctorDateOfBirth = json['doctorDateOfBirth'];
    prescriptionId = json['prescriptionId'];
    referStatus = json['referStatus'];
    appNames = json['appNames'];
    cancellationReason = json['cancellationReason'];
    otherCancellationReason = json['otherCancellationReason'];
    investigationTypeIds = json['investigationTypeIds'].cast<int>();
    investigationIds = json['investigationIds'].cast<int>();
    // investigations = json['investigations'];
    // investigationTypes = json['investigationTypes'];
    if (json['medicalInvestigations'] != null) {
      medicalInvestigations = <MedicalInvestigationDTO>[];
      json['medicalInvestigations'].forEach((v) {
        medicalInvestigations!.add(MedicalInvestigationDTO.fromJson(v));
      });
    }
    discountPercentage = json['discountPercentage'];
    companyId = json['companyId'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['userUUID'] = userUUID;
    data['patientName'] = patientName;
    data['patientPhone'] = patientPhone;
    data['patientGender'] = patientGender;
    data['patientDateOfBirth'] = patientDateOfBirth;
    data['description'] = description;
    data['billNo'] = billNo;
    data['billAmount'] = billAmount;
    data['referDate'] = referDate;
    data['receivedOnDate'] = receivedOnDate;
    data['releasedOnDate'] = releasedOnDate;
    data['cancelledOnDate'] = cancelledOnDate;
    data['disease'] = disease;
    data['referTo'] = referTo;
    data['reason'] = reason;
    data['path'] = path;
    data['parentReferId'] = parentReferId;
    data['createdBy'] = createdBy;
    data['facilityId'] = facilityId;
    data['facilityName'] = facilityName;
    data['facilityTypeCode'] = facilityTypeCode;
    data['doctorId'] = doctorId;
    data['doctorUuId'] = doctorUuId;
    data['doctorName'] = doctorName;
    data['doctorPhone'] = doctorPhone;
    data['doctorDateOfBirth'] = doctorDateOfBirth;
    data['prescriptionId'] = prescriptionId;
    data['referStatus'] = referStatus;
    data['appNames'] = appNames;
    data['cancellationReason'] = cancellationReason;
    data['otherCancellationReason'] = otherCancellationReason;
    data['investigationTypeIds'] = investigationTypeIds;
    data['investigationIds'] = investigationIds;
    // data['investigations'] = investigations;
    // data['investigationTypes'] = investigationTypes;
    if (medicalInvestigations != null) {
      data['medicalInvestigations'] =
          medicalInvestigations!.map((v) => v.toJson()).toList();
    }
    data['discountPercentage'] = discountPercentage;
    data['companyId'] = companyId;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    return data;
  }

  static List<ReferralDTO> listFromJson(list) =>
      List<ReferralDTO>.from(list.map((x) => ReferralDTO.fromJson(x)));
}