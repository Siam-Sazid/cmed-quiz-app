import 'dart:ffi';

import '../../../../base/base_dto.dart';

class MemberDTO extends BaseDTO{
  String? additionalNote;
  Long? birthCertificateNumber;
  String? birthPlace;
  Long? birthday;
  int? bloodGroup;
  BloodGroupObj? bloodGroupObj;
  Long? companyEmployeeId;
  String? companyJobTitle;
  Long? dateOfConception;
  bool? dead;
  bool? diabetic;
  DisabilityDTO? disability;
  bool? disable;
  Long? educationQualification;
  Long? educationQualificationBn;
  String? email;
  bool? familyDiabetes;
  bool? familyHyperTension;
  String? fatherName;
  String? fatherNameBn;
  String? firstName;
  String? firstNameBn;
  bool? freedomFighter;
  int? gender;
  bool? hadStroke;
  bool? hasCancer;
  bool? hasCardiovascularDisease;
  bool? hasCopd;
  bool? hasElectricity;
  bool? hasHealthCard;
  bool? hypertensive;
  Long? healthCardIssueDate;
  double? height;
  int? id;
  String? lastName;
  String? lastNameBn;
  int? maritalStatus;
  MaritalStatusObj? maritalStatusObj;
  String? motherName;
  String? motherNameBn;
  String? nameBn;
  Long? nationalId;
  String? nationality;
  int? numberOfTeeth;
  bool? oldAgePension;
  String? organizationName;
  String? permanentAddress;
  String? permanentAddressId;
  String? photo;
  bool? pregnant;
  String? presentAddress;
  int? presentAddressId;
  String? primaryOccupation;
  int? religion;
  bool? schoolGoingChildren;
  int? secondaryOccupation;
  Long? userId;
  int? weight;

  MemberDTO(
  {this.additionalNote,
  this.birthCertificateNumber,
  this.birthPlace,
  this.birthday,
  this.bloodGroup,
  this.bloodGroupObj,
  this.companyEmployeeId,
  this.companyJobTitle,
  this.dateOfConception,
  this.dead,
  this.diabetic,
  this.disability,
  this.disable,
  this.educationQualification,
  this.educationQualificationBn,
  this.email,
  this.familyDiabetes,
  this.familyHyperTension,
  this.fatherName,
  this.fatherNameBn,
  this.firstName,
  this.firstNameBn,
  this.freedomFighter,
  this.gender,
  this.hadStroke,
  this.hasCancer,
  this.hasCardiovascularDisease,
  this.hasCopd,
  this.hasElectricity,
  this.hasHealthCard,
  this.hypertensive,
  this.healthCardIssueDate,
  this.height,
  this.id,
  this.lastName,
  this.lastNameBn,
  this.maritalStatus,
  this.maritalStatusObj,
  this.motherName,
  this.motherNameBn,
  this.nameBn,
  this.nationalId,
  this.nationality,
  this.numberOfTeeth,
  this.oldAgePension,
  this.organizationName,
  this.permanentAddress,
  this.permanentAddressId,
  this.photo,
  this.pregnant,
  this.presentAddress,
  this.presentAddressId,
  this.primaryOccupation,
  this.religion,
  this.schoolGoingChildren,
  this.secondaryOccupation,
  this.userId,
  this.weight});

  MemberDTO.fromJson(Map<String, dynamic> json) {
  additionalNote = json['additional_note'];
  birthCertificateNumber = json['birth_certificate_number'];
  birthPlace = json['birth_place'];
  birthday = json['birthday'];
  bloodGroup = json['blood_group'];
  bloodGroupObj = json['blood_group_obj'];
  companyEmployeeId = json['company_employee_id'];
  companyJobTitle = json['company_job_title'];
  dateOfConception = json['date_of_conception'];
  dead = json['dead'];
  diabetic = json['diabetic'];
  disability = json['disability'];
  disable = json['disable'];
  educationQualification = json['education_qualification'];
  educationQualificationBn = json['education_qualification_bn'];
  email = json['email'];
  familyDiabetes = json['family_diabetes'];
  familyHyperTension = json['family_hyper_tension'];
  fatherName = json['father_name'];
  fatherNameBn = json['father_name_bn'];
  firstName = json['first_name'];
  firstNameBn = json['first_name_bn'];
  freedomFighter = json['freedom_fighter'];
  gender = json['gender'];
  hadStroke = json['had_stroke'];
  hasCancer = json['has_cancer'];
  hasCardiovascularDisease = json['has_cardiovascular_disease'];
  hasCopd = json['has_copd'];
  hasElectricity = json['has_electricity'];
  hasHealthCard = json['has_health_card'];
  hypertensive = json['hypertensive'];
  healthCardIssueDate = json['health_card_issue_date'];
  height = json['height'];
  id = json['id'];
  lastName = json['last_name'];
  lastNameBn = json['last_name_bn'];
  maritalStatus = json['marital_status'];
  maritalStatusObj = json['marital_status_obj'];
  motherName = json['mother_name'];
  motherNameBn = json['mother_name_bn'];
  nameBn = json['name_bn'];
  nationalId = json['national_id'];
  nationality = json['nationality'];
  numberOfTeeth = json['number_of_teeth'];
  oldAgePension = json['old_age_pension'];
  organizationName = json['organization_name'];
  permanentAddress = json['permanent_address'];
  permanentAddressId = json['permanent_address_id'];
  photo = json['photo'];
  pregnant = json['pregnant'];
  presentAddress = json['present_address'];
  presentAddressId = json['present_address_id'];
  primaryOccupation = json['primary_occupation'];
  religion = json['religion'];
  schoolGoingChildren = json['school_going_children'];
  secondaryOccupation = json['secondary_occupation'];
  userId = json['user_id'];
  weight = json['weight'];
  }

  Map<String, dynamic> toJson() {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['additional_note'] = this.additionalNote;
  data['birth_certificate_number'] = this.birthCertificateNumber;
  data['birth_place'] = this.birthPlace;
  data['birthday'] = this.birthday;
  data['blood_group'] = this.bloodGroup;
  data['blood_group_obj'] = this.bloodGroupObj;
  data['company_employee_id'] = this.companyEmployeeId;
  data['company_job_title'] = this.companyJobTitle;
  data['date_of_conception'] = this.dateOfConception;
  data['dead'] = this.dead;
  data['diabetic'] = this.diabetic;
  data['disability'] = this.disability;
  data['disable'] = this.disable;
  data['education_qualification'] = this.educationQualification;
  data['education_qualification_bn'] = this.educationQualificationBn;
  data['email'] = this.email;
  data['family_diabetes'] = this.familyDiabetes;
  data['family_hyper_tension'] = this.familyHyperTension;
  data['father_name'] = this.fatherName;
  data['father_name_bn'] = this.fatherNameBn;
  data['first_name'] = this.firstName;
  data['first_name_bn'] = this.firstNameBn;
  data['freedom_fighter'] = this.freedomFighter;
  data['gender'] = this.gender;
  data['had_stroke'] = this.hadStroke;
  data['has_cancer'] = this.hasCancer;
  data['has_cardiovascular_disease'] = this.hasCardiovascularDisease;
  data['has_copd'] = this.hasCopd;
  data['has_electricity'] = this.hasElectricity;
  data['has_health_card'] = this.hasHealthCard;
  data['hypertensive'] = this.hypertensive;
  data['health_card_issue_date'] = this.healthCardIssueDate;
  data['height'] = this.height;
  data['id'] = this.id;
  data['last_name'] = this.lastName;
  data['last_name_bn'] = this.lastNameBn;
  data['marital_status'] = this.maritalStatus;
  data['marital_status_obj'] = this.maritalStatusObj;
  data['mother_name'] = this.motherName;
  data['mother_name_bn'] = this.motherNameBn;
  data['name_bn'] = this.nameBn;
  data['national_id'] = this.nationalId;
  data['nationality'] = this.nationality;
  data['number_of_teeth'] = this.numberOfTeeth;
  data['old_age_pension'] = this.oldAgePension;
  data['organization_name'] = this.organizationName;
  data['permanent_address'] = this.permanentAddress;
  data['permanent_address_id'] = this.permanentAddressId;
  data['photo'] = this.photo;
  data['pregnant'] = this.pregnant;
  data['present_address'] = this.presentAddress;
  data['present_address_id'] = this.presentAddressId;
  data['primary_occupation'] = this.primaryOccupation;
  data['religion'] = this.religion;
  data['school_going_children'] = this.schoolGoingChildren;
  data['secondary_occupation'] = this.secondaryOccupation;
  data['user_id'] = this.userId;
  data['weight'] = this.weight;
  return data;
  }
  }

class MaritalStatusObj {
}

class DisabilityDTO {
}

class BloodGroupObj {
}