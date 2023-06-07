class AgentDetailsDto {
  AgentDetailsDto({
      this.training, 
      this.id, 
      this.uuid, 
      this.createdAt, 
      this.lastUpdated, 
      this.createdById, 
      this.updatedById, 
      this.image, 
      this.name, 
      this.nameBn, 
      this.rootAgentId, 
      this.rootAgentName, 
      this.parentAgentName, 
      this.parentAgentNameBn, 
      this.companyName, 
      this.designation, 
      this.description, 
      this.manufacturerName, 
      this.purchaseCommissionRate, 
      this.serviceRate, 
      this.serviceRateIncentive, 
      this.promoCode, 
      this.transactional, 
      this.useParentPaymentAcc, 
      this.prescriptionShareType, 
      this.parentId, 
      this.companyId, 
      this.userId, 
      this.parentUserId, 
      this.usersName, 
      this.usersPhoneNumber, 
      this.address, 
      this.agentTypeId, 
      this.agentTypeCode, 
      this.services, 
      this.availableServices, 
      this.operationAreas, 
      this.operationAreasInfo, 
      this.agentPath, 
      this.availableStrips, 
      this.facilityName, 
      this.facility, 
      this.address1, 
      this.address2, 
      this.divisionName, 
      this.divisionId, 
      this.districtName, 
      this.districtId, 
      this.upazilaName, 
      this.upazilaId, 
      this.unionName, 
      this.unionId, 
      this.statisticsSummaryEnabled, 
      this.bmdcRegNo, 
      this.degree, 
      this.programStartingYear, 
      this.activeAgents, 
      this.agreementId, 
      this.agreementPhoneNumber, 
      this.speciality, 
      this.specialityName, 
      this.chamberAddress,});

  AgentDetailsDto.fromJson(dynamic json) {
    training = json['training'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    image = json['image'];
    name = json['name'];
    nameBn = json['name_bn'];
    rootAgentId = json['root_agent_id'];
    rootAgentName = json['root_agent_name'];
    parentAgentName = json['parent_agent_name'];
    parentAgentNameBn = json['parent_agent_name_bn'];
    companyName = json['company_name'];
    designation = json['designation'];
    description = json['description'];
    manufacturerName = json['manufacturer_name'];
    purchaseCommissionRate = json['purchase_commission_rate'];
    serviceRate = json['service_rate'];
    serviceRateIncentive = json['service_rate_incentive'];
    promoCode = json['promo_code'];
    transactional = json['transactional'];
    useParentPaymentAcc = json['use_parent_payment_acc'];
    prescriptionShareType = json['prescription_share_type'];
    parentId = json['parent_id'];
    companyId = json['company_id'];
    userId = json['user_id'];
    parentUserId = json['parent_user_id'];
    usersName = json['users_name'];
    usersPhoneNumber = json['users_phone_number'];
    address = json['address'];
    agentTypeId = json['agent_type_id'];
    agentTypeCode = json['agent_type_code'];
    services = json['services'] != null ? json['services'].cast<num>() : [];
    if (json['available_services'] != null) {
      availableServices = [];
      json['available_services'].forEach((v) {
        availableServices?.add(AvailableServices.fromJson(v));
      });
    }
    operationAreas = json['operation_areas'];
    operationAreasInfo = json['operation_areas_info'];
    agentPath = json['agent_path'];
    availableStrips = json['available_strips'];
    facilityName = json['facility_name'];
    facility = json['facility'];
    address1 = json['address_1'];
    address2 = json['address_2'];
    divisionName = json['division_name'];
    divisionId = json['division_id'];
    districtName = json['district_name'];
    districtId = json['district_id'];
    upazilaName = json['upazila_name'];
    upazilaId = json['upazila_id'];
    unionName = json['union_name'];
    unionId = json['union_id'];
    statisticsSummaryEnabled = json['statistics_summary_enabled'];
    bmdcRegNo = json['bmdc_reg_no'];
    degree = json['degree'];
    programStartingYear = json['program_starting_year'];
    activeAgents = json['active_agents'];
    agreementId = json['agreement_id'];
    agreementPhoneNumber = json['agreement_phone_number'];
    speciality = json['speciality'];
    specialityName = json['speciality_name'];
    chamberAddress = json['chamber_address'];
  }
  String? training;
  num? id;
  String? uuid;
  num? createdAt;
  num? lastUpdated;
  num? createdById;
  num? updatedById;
  String? image;
  String? name;
  String? nameBn;
  num? rootAgentId;
  String? rootAgentName;
  String? parentAgentName;
  String? parentAgentNameBn;
  String? companyName;
  String? designation;
  String? description;
  String? manufacturerName;
  num? purchaseCommissionRate;
  num? serviceRate;
  num? serviceRateIncentive;
  String? promoCode;
  bool? transactional;
  bool? useParentPaymentAcc;
  String? prescriptionShareType;
  num? parentId;
  num? companyId;
  num? userId;
  num? parentUserId;
  String? usersName;
  String? usersPhoneNumber;
  String? address;
  num? agentTypeId;
  String? agentTypeCode;
  List<num>? services;
  List<AvailableServices>? availableServices;
  dynamic operationAreas;
  dynamic operationAreasInfo;
  String? agentPath;
  num? availableStrips;
  String? facilityName;
  String? facility;
  num? address1;
  String? address2;
  String? divisionName;
  num? divisionId;
  String? districtName;
  num? districtId;
  String? upazilaName;
  num? upazilaId;
  String? unionName;
  num? unionId;
  bool? statisticsSummaryEnabled;
  String? bmdcRegNo;
  String? degree;
  num? programStartingYear;
  String? activeAgents;
  String? agreementId;
  String? agreementPhoneNumber;
  String? speciality;
  String? specialityName;
  String? chamberAddress;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['training'] = training;
    map['id'] = id;
    map['uuid'] = uuid;
    map['created_at'] = createdAt;
    map['last_updated'] = lastUpdated;
    map['created_by_id'] = createdById;
    map['updated_by_id'] = updatedById;
    map['image'] = image;
    map['name'] = name;
    map['name_bn'] = nameBn;
    map['root_agent_id'] = rootAgentId;
    map['root_agent_name'] = rootAgentName;
    map['parent_agent_name'] = parentAgentName;
    map['parent_agent_name_bn'] = parentAgentNameBn;
    map['company_name'] = companyName;
    map['designation'] = designation;
    map['description'] = description;
    map['manufacturer_name'] = manufacturerName;
    map['purchase_commission_rate'] = purchaseCommissionRate;
    map['service_rate'] = serviceRate;
    map['service_rate_incentive'] = serviceRateIncentive;
    map['promo_code'] = promoCode;
    map['transactional'] = transactional;
    map['use_parent_payment_acc'] = useParentPaymentAcc;
    map['prescription_share_type'] = prescriptionShareType;
    map['parent_id'] = parentId;
    map['company_id'] = companyId;
    map['user_id'] = userId;
    map['parent_user_id'] = parentUserId;
    map['users_name'] = usersName;
    map['users_phone_number'] = usersPhoneNumber;
    map['address'] = address;
    map['agent_type_id'] = agentTypeId;
    map['agent_type_code'] = agentTypeCode;
    map['services'] = services;
    if (availableServices != null) {
      map['available_services'] = availableServices?.map((v) => v.toJson()).toList();
    }
    map['operation_areas'] = operationAreas;
    map['operation_areas_info'] = operationAreasInfo;
    map['agent_path'] = agentPath;
    map['available_strips'] = availableStrips;
    map['facility_name'] = facilityName;
    map['facility'] = facility;
    map['address_1'] = address1;
    map['address_2'] = address2;
    map['division_name'] = divisionName;
    map['division_id'] = divisionId;
    map['district_name'] = districtName;
    map['district_id'] = districtId;
    map['upazila_name'] = upazilaName;
    map['upazila_id'] = upazilaId;
    map['union_name'] = unionName;
    map['union_id'] = unionId;
    map['statistics_summary_enabled'] = statisticsSummaryEnabled;
    map['bmdc_reg_no'] = bmdcRegNo;
    map['degree'] = degree;
    map['program_starting_year'] = programStartingYear;
    map['active_agents'] = activeAgents;
    map['agreement_id'] = agreementId;
    map['agreement_phone_number'] = agreementPhoneNumber;
    map['speciality'] = speciality;
    map['speciality_name'] = specialityName;
    map['chamber_address'] = chamberAddress;
    return map;
  }

}

class AvailableServices {
  AvailableServices({
      this.name, 
      this.code, 
      this.description, 
      this.image, 
      this.tags, 
      this.id, 
      this.uuid, 
      this.createdAt, 
      this.lastUpdated, 
      this.createdById, 
      this.updatedById, 
      this.nameBn, 
      this.codeId, 
      this.attributes,});

  AvailableServices.fromJson(dynamic json) {
    name = json['name'];
    code = json['code'];
    description = json['description'];
    image = json['image'];
    tags = json['tags'] != null ? json['tags'].cast<String>() : [];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    nameBn = json['name_bn'];
    codeId = json['code_id'];
    if (json['attributes'] != null) {
      attributes = [];
      json['attributes'].forEach((v) {
        attributes?.add(Attributes.fromJson(v));
      });
    }
  }
  String? name;
  String? code;
  String? description;
  String? image;
  List<String>? tags;
  num? id;
  String? uuid;
  num? createdAt;
  num? lastUpdated;
  num? createdById;
  num? updatedById;
  String? nameBn;
  num? codeId;
  List<Attributes>? attributes;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['code'] = code;
    map['description'] = description;
    map['image'] = image;
    map['tags'] = tags;
    map['id'] = id;
    map['uuid'] = uuid;
    map['created_at'] = createdAt;
    map['last_updated'] = lastUpdated;
    map['created_by_id'] = createdById;
    map['updated_by_id'] = updatedById;
    map['name_bn'] = nameBn;
    map['code_id'] = codeId;
    if (attributes != null) {
      map['attributes'] = attributes?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Attributes {
  Attributes({
      this.name, 
      this.unit, 
      this.code, 
      this.order, 
      this.id, 
      this.uuid, 
      this.createdAt, 
      this.lastUpdated, 
      this.createdById, 
      this.updatedById, 
      this.measurementTypeId,});

  Attributes.fromJson(dynamic json) {
    name = json['name'];
    unit = json['unit'];
    code = json['code'];
    order = json['order'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    measurementTypeId = json['measurement_type_id'];
  }
  String? name;
  String? unit;
  String? code;
  num? order;
  num? id;
  String? uuid;
  num? createdAt;
  num? lastUpdated;
  num? createdById;
  num? updatedById;
  num? measurementTypeId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['unit'] = unit;
    map['code'] = code;
    map['order'] = order;
    map['id'] = id;
    map['uuid'] = uuid;
    map['created_at'] = createdAt;
    map['last_updated'] = lastUpdated;
    map['created_by_id'] = createdById;
    map['updated_by_id'] = updatedById;
    map['measurement_type_id'] = measurementTypeId;
    return map;
  }

}