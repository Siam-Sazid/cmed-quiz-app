import 'package:cmed_user_app_flutter/base/base_dto.dart';

import '../../../address/domain/dto/address_dto.dart';
import '../../../address/domain/dto/district_dto.dart';
import '../../../address/domain/dto/division_dto.dart';
import '../../../address/domain/dto/union_dto.dart';
import '../../../address/domain/dto/upazila_dto.dart';

class FacilityDTO extends BaseDTO {
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? createdById;
  int? updatedById;
  String? nameEn;
  String? nameBn;
  String? phone;
  String? email;
  String? image;

  String? code;
  int? facilityTypeId;
  String? facilityTypeCode;
  int? primaryAddressId;
  Address? address;
  Division? division;
  District? district;
  Upazila? upazila;
  Union? union;
  List<int>? memberBenefits;
  List<MemberBenefits>? memberBenefitDto;
  String? description;
  String? contactPersonName;
  String? contactPersonDesignation;
  int? noOfCovidBed;
  int? noOfIcuBed;
  int? noOfCovidCabin;
  int? noOfO2Cylinder;
  int? noOfVentilator;
  bool? available;

  FacilityDTO(
      {this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
        this.createdById,
        this.updatedById,
        this.nameEn,
        this.nameBn,
        this.phone,
        this.email,
        this.image,
        this.code,
        this.facilityTypeId,
        this.facilityTypeCode,
        this.primaryAddressId,
        this.address,
        this.division,
        this.district,
        this.upazila,
        this.union,
        this.memberBenefits,
        this.memberBenefitDto,
        this.description,
        this.contactPersonName,
        this.contactPersonDesignation,
        this.noOfCovidBed,
        this.noOfIcuBed,
        this.noOfCovidCabin,
        this.noOfO2Cylinder,
        this.noOfVentilator,
        this.available});

  FacilityDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    nameEn = json['name_en'];
    nameBn = json['name_bn'];
    phone = json['phone'];
    email = json['email'];
    image = json['image'];
    code = json['code'];
    facilityTypeId = json['facility_type_id'];
    facilityTypeCode = json['facility_type_code'];
    primaryAddressId = json['primary_address_id'];
    address =
    json['address'] != null ? Address.fromJson(json['address']) : null;
    division = json['division'] != null
        ? Division.fromJson(json['division'])
        : null;
    district = json['district'] != null
        ? District.fromJson(json['district'])
        : null;
    upazila =
    json['upazila'] != null ? Upazila.fromJson(json['upazila']) : null;
    union = json['union'] != null ? Union.fromJson(json['union']) : null;
    memberBenefits = json['member_benefits']?.cast<int>();
    if (json['member_benefitDto'] != null) {
      memberBenefitDto = <MemberBenefits>[];
      json['member_benefitDto'].forEach((v) {
        memberBenefitDto!.add(MemberBenefits.fromJson(v));
      });
    }
    description = json['description'];
    contactPersonName = json['contact_person_name'];
    contactPersonDesignation = json['contact_person_designation'];
    noOfCovidBed = json['no_of_covid_bed'];
    noOfIcuBed = json['no_of_icu_bed'];
    noOfCovidCabin = json['no_of_covid_cabin'];
    noOfO2Cylinder = json['no_of_o2_cylinder'];
    noOfVentilator = json['no_of_ventilator'];
    available = json['available'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['created_by_id'] = createdById;
    data['updated_by_id'] = updatedById;
    data['name_en'] = nameEn;
    data['name_bn'] = nameBn;
    data['phone'] = phone;
    data['email'] = email;
    data['image'] = image;
    data['code'] = code;
    data['facility_type_id'] = facilityTypeId;
    data['facility_type_code'] = facilityTypeCode;
    data['primary_address_id'] = primaryAddressId;
    if (address != null) {
      data['address'] = address!.toJson();
    }
    if (division != null) {
      data['division'] = division!.toJson();
    }
    if (district != null) {
      data['district'] = district!.toJson();
    }
    if (upazila != null) {
      data['upazila'] = upazila!.toJson();
    }
    if (union != null) {
      data['union'] = union!.toJson();
    }
    data['member_benefits'] = memberBenefits;
    if (memberBenefitDto != null) {
      data['member_benefitDto'] =
          memberBenefitDto!.map((v) => v.toJson()).toList();
    }
    data['description'] = description;
    data['contact_person_name'] = contactPersonName;
    data['contact_person_designation'] = contactPersonDesignation;
    data['no_of_covid_bed'] = noOfCovidBed;
    data['no_of_icu_bed'] = noOfIcuBed;
    data['no_of_covid_cabin'] = noOfCovidCabin;
    data['no_of_o2_cylinder'] = noOfO2Cylinder;
    data['no_of_ventilator'] = noOfVentilator;
    data['available'] = available;
    return data;
  }

  String? getBenefits() {
    var benefits = "";
    for(var b in memberBenefitDto!) {
      benefits = "$benefits\n${b.name}";
    }
    if(benefits.toString().isNotEmpty) {
      return benefits.toString().replaceAll(",", "").trim() ?? "";
    } else {
      return null;
    }
  }
}

class MemberBenefits {
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? createdById;
  int? updatedById;
  String? name;
  String? code;

  MemberBenefits(
      {this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
        this.createdById,
        this.updatedById,
        this.name,
        this.code});

  MemberBenefits.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    name = json['name'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['created_by_id'] = createdById;
    data['updated_by_id'] = updatedById;
    data['name'] = name;
    data['code'] = code;
    return data;
  }
}
