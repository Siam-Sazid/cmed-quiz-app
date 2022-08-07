class FacilityAssociationDTO {
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? createdById;
  int? updatedById;
  int? facilityId;
  String? facilityUuId;
  String? facilityNameEn;
  String? facilityNameBn;
  String? facilityCode;
  String? facilityTypeCode;
  String? facilityPhone;
  String? facilityEmail;
  int? agentId;
  String? agentUuId;
  String? agentNameEn;
  String? agentNameBn;
  String? agentCode;

  FacilityAssociationDTO(
      {this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
        this.createdById,
        this.updatedById,
        this.facilityId,
        this.facilityUuId,
        this.facilityNameEn,
        this.facilityNameBn,
        this.facilityCode,
        this.facilityTypeCode,
        this.facilityPhone,
        this.facilityEmail,
        this.agentId,
        this.agentUuId,
        this.agentNameEn,
        this.agentNameBn,
        this.agentCode});

  FacilityAssociationDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    facilityId = json['facility_id'];
    facilityUuId = json['facility_uuId'];
    facilityNameEn = json['facility_name_en'];
    facilityNameBn = json['facility_name_bn'];
    facilityCode = json['facility_code'];
    facilityTypeCode = json['facility_type_code'];
    facilityPhone = json['facility_phone'];
    facilityEmail = json['facility_email'];
    agentId = json['agent_id'];
    agentUuId = json['agent_uuId'];
    agentNameEn = json['agent_name_en'];
    agentNameBn = json['agent_name_bn'];
    agentCode = json['agent_code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['created_by_id'] = createdById;
    data['updated_by_id'] = updatedById;
    data['facility_id'] = facilityId;
    data['facility_uuId'] = facilityUuId;
    data['facility_name_en'] = facilityNameEn;
    data['facility_name_bn'] = facilityNameBn;
    data['facility_code'] = facilityCode;
    data['facility_type_code'] = facilityTypeCode;
    data['facility_phone'] = facilityPhone;
    data['facility_email'] = facilityEmail;
    data['agent_id'] = agentId;
    data['agent_uuId'] = agentUuId;
    data['agent_name_en'] = agentNameEn;
    data['agent_name_bn'] = agentNameBn;
    data['agent_code'] = agentCode;
    return data;
  }

  static List<FacilityAssociationDTO> listFromJson(list) =>
      List<FacilityAssociationDTO>.from(list.map((x) => FacilityAssociationDTO.fromJson(x)));
}