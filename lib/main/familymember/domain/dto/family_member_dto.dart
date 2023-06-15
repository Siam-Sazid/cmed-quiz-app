import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/symptoms_after_taken_vaccine_dto.dart';
import 'package:get/get.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';


class FamilyMember {
  int? userId;
  int? addressId;
  String? userUuid;
  String? addressUuid;
  int? birthday;
  int? bloodGroup;
  MasterDataDTO? bloodGroupObj;
  int? createdById;
  String? createdByUuid;
  double? height;
  bool? diabetic;
  int? educationalInstitute;
  MasterDataDTO? educationalInstituteObj;
  int? educationalQualification;
  MasterDataDTO? educationalQualificationObj;
  String? email;
  bool? familyMember;
  String? fathersName;
  String? firstNameBn;
  String? firstNameEn;
  int? gender;
  MasterDataDTO? genderObj;
  bool? hadStroke;
  bool? hasAsthma;
  bool? hasBirthCertificate;
  bool? hasCancer;
  bool? hasCardiovascularDisease;
  bool? hasCopd;
  bool? hasHealthCard;
  bool? hasKidneyDisease;
  bool? householdHead;
  int? householdId;
  String? householdUuid;
  bool? hypertensive;
  int? id;
  bool? isFamilyMember;
  bool? isGovtOfficial;
  bool? isHealthWorker;
  bool? isPoor;
  String? photo;
  int? lastMeasured;
  String? lastNameBn;
  String? lastNameEn;
  int? maritalStatus;
  MasterDataDTO? maritalStatusObj;
  String? memberId;
  String? motherMemberUUID;
  int? motherMemberId;
  String? mothersName;
  String? nationality;
  String? nidNumber;
  String? phone;
  bool? poor;
  bool? pregnant;
  int? primaryOccupation;
  MasterDataDTO? primaryOccupationObj;
  String? reason;
  int? referDate;
  List<MasterDataDTO>? relatedMembers;
  int? relationWithHouseholdHead;
  MasterDataDTO? relationWithHouseholdHeadObj;
  int? religion;
  MasterDataDTO? religionObj;
  int? secondaryOccupation;
  int? createdAt;
  int? lastUpdated;
  MasterDataDTO? secondaryOccupationObj;
  List<SymptomsAfterTakenVaccine>? symptomsAfterTakenVaccine;
  String? username;
  String? uuid;
  String? ageInText;

  FamilyMember({
    this.ageInText,
    this.userId,
    this.addressId,
    this.userUuid,
    this.addressUuid,
    this.birthday,
    this.bloodGroup,
    this.primaryOccupationObj,
    this.bloodGroupObj,
    this.createdById,
    this.createdByUuid,
    this.height,
    this.diabetic,
    this.educationalInstitute,
    this.educationalInstituteObj,
    this.educationalQualification,
    this.educationalQualificationObj,
    this.email,
    this.familyMember,
    this.fathersName,
    this.firstNameBn,
    this.firstNameEn,
    this.gender,
    this.genderObj,
    this.hadStroke,
    this.hasAsthma,
    this.hasBirthCertificate,
    this.hasCancer,
    this.hasCardiovascularDisease,
    this.hasCopd,
    this.hasHealthCard,
    this.hasKidneyDisease,
    this.householdHead,
    this.householdId,
    this.householdUuid,
    this.hypertensive,
    this.id,
    this.isFamilyMember,
    this.isGovtOfficial,
    this.isHealthWorker,
    this.isPoor,
    this.photo,
    this.lastMeasured,
    this.lastNameBn,
    this.lastNameEn,
    this.maritalStatus,
    this.maritalStatusObj,
    this.memberId,
    this.motherMemberUUID,
    this.motherMemberId,
    this.mothersName,
    this.nationality,
    this.nidNumber,
    this.phone,
    this.poor,
    this.pregnant,
    this.primaryOccupation,
    this.reason,
    this.referDate,
    this.relatedMembers,
    this.relationWithHouseholdHead,
    this.relationWithHouseholdHeadObj,
    this.religion,
    this.religionObj,
    this.secondaryOccupation,
    this.createdAt,
    this.lastUpdated,
    this.secondaryOccupationObj,
    this.symptomsAfterTakenVaccine,
    this.username,
    this.uuid,
  });

  FamilyMember.fromJson(Map<String, dynamic> json) {
    hypertensive = json['hypertensive'];
    religion = json['religion'];
    poor = json['poor'];
    familyMember = json['familyMember'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    memberId = json['member_id'];
    pregnant = json['pregnant'];
    lastMeasured = json['last_measured'];
    firstNameBn = json['first_name_bn'];
    lastNameBn = json['last_name_bn'];
    firstNameEn = json['first_name_en'];
    lastNameEn = json['last_name_en'];
    fathersName = json['fathers_name'];
    mothersName = json['mothers_name'];
    nidNumber = json['nid_number'];
    nationality = json['nationality'];
    phone = json['phone'];
    birthday = json['birthday'];
    householdHead = json['household_head'];
    hasCardiovascularDisease = json['has_cardiovascular_disease'];
    hadStroke = json['had_stroke'];
    hasCancer = json['has_cancer'];
    hasCopd = json['has_copd'];
    height = json['height'];
    diabetic = json['diabetic'];
    hasAsthma = json['has_asthma'];

    relationWithHouseholdHead = json['relation_with_household_head'];
    relationWithHouseholdHeadObj = json['relation_with_household_head_obj'] != null ? MasterDataDTO.fromJson(json['relation_with_household_head_obj']) : null;

    gender = json['gender'];
    genderObj = json['gender_obj'] != null ? MasterDataDTO.fromJson(json['gender_obj']) : null;

    bloodGroup = json['blood_group'];
    bloodGroupObj = json['blood_group_obj'] != null ? MasterDataDTO.fromJson(json['blood_group_obj']) : null;

    maritalStatus = json['marital_status'];
    maritalStatusObj = json['marital_status_obj'] != null ? MasterDataDTO.fromJson(json['marital_status_obj']) : null;

    religionObj = json['religion_obj'] != null ? MasterDataDTO.fromJson(json['religion_obj']) : null;

    educationalQualification = json['educational_qualification'];
    educationalQualificationObj = json['educational_qualification_obj'] != null ? MasterDataDTO.fromJson(json['educational_qualification_obj']) : null;

    educationalInstitute = json['educational_institute'];
    educationalInstituteObj = json['educational_institute_obj'] != null ? MasterDataDTO.fromJson(json['educational_institute_obj']) : null;

    primaryOccupation = json['primary_occupation'];
    primaryOccupationObj = json['primary_occupation_obj'] != null ? MasterDataDTO.fromJson(json['primary_occupation_obj']) : null;

    secondaryOccupation = json['secondary_occupation'];
    secondaryOccupationObj = json['secondary_occupation_obj'] != null ? MasterDataDTO.fromJson(json['secondary_occupation_obj']) : null;
    hasHealthCard = json['has_health_card'];

    if (json['symptoms_after_taken_vaccine'] != null) {
      symptomsAfterTakenVaccine = <SymptomsAfterTakenVaccine>[];
      json['symptoms_after_taken_vaccine'].forEach((v) {
        symptomsAfterTakenVaccine!.add(SymptomsAfterTakenVaccine.fromJson(v));
      });
    }

    householdId = json['household_id'];
    householdUuid = json['household_uuid'];
    isFamilyMember = json['is_family_member'];
    userId = json['user_id'];
    username = json['username'];
    userUuid = json['user_uuid'];
    addressId = json['address_id'];
    addressUuid = json['address_uuid'];
    isHealthWorker = json['is_health_worker'];
    isGovtOfficial = json['is_govt_official'];
    isPoor = json['is_poor'];
    photo = json['photo'];

    if (json['related_members'] != null) {
      relatedMembers = <MasterDataDTO>[];
      json['related_members'].forEach((v) {
        relatedMembers!.add(MasterDataDTO.fromJson(v));
      });
    }
    motherMemberId = json['mother_member_id'];
    motherMemberUUID = json['mother_member_UUID'];
    hasKidneyDisease = json['has_kidney_disease'];
    hasBirthCertificate = json['has_birth_certificate'];
    referDate = json['refer_date'];
    reason = json['reason'];
    createdById = json['created_by_id'];
    createdByUuid = json['created_by_uuid'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['hypertensive'] = hypertensive;
    data['religion'] = religion;
    data['poor'] = poor;
    data['familyMember'] = familyMember;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['member_id'] = memberId;
    data['pregnant'] = pregnant;
    data['last_measured'] = lastMeasured;
    data['first_name_bn'] = firstNameBn;
    data['last_name_bn'] = lastNameBn;
    data['first_name_en'] = firstNameEn;
    data['last_name_en'] = lastNameEn;
    data['fathers_name'] = fathersName;
    data['mothers_name'] = mothersName;
    data['nid_number'] = nidNumber;
    data['nationality'] = nationality;
    data['phone'] = phone;
    data['photo'] = photo;
    data['birthday'] = birthday;
    data['household_head'] = householdHead;
    data['has_cardiovascular_disease'] = hasCardiovascularDisease;
    data['had_stroke'] = hadStroke;
    data['has_cancer'] = hasCancer;
    data['has_copd'] = hasCopd;
    data['height'] = height;
    data['diabetic'] = diabetic;
    data['has_asthma'] = hasAsthma;
    data['relation_with_household_head'] = relationWithHouseholdHead;
    data['relation_with_household_head_obj'] = relationWithHouseholdHeadObj;
    data['gender'] = gender;
    data['gender_obj'] = genderObj;
    data['blood_group'] = bloodGroup;
    data['blood_group_obj'] = bloodGroupObj;
    data['marital_status'] = maritalStatus;
    data['marital_status_obj'] = maritalStatusObj;
    data['religion_obj'] = religionObj;
    data['educational_qualification'] = educationalQualification;
    data['educational_qualification_obj'] = educationalQualificationObj;
    data['educational_institute'] = educationalInstitute;
    data['educational_institute_obj'] = educationalInstituteObj;
    data['primary_occupation'] = primaryOccupation;
    data['primary_occupation_obj'] = primaryOccupationObj;
    data['secondary_occupation'] = secondaryOccupation;
    data['secondary_occupation_obj'] = secondaryOccupationObj;
    data['has_health_card'] = hasHealthCard;
    data['symptoms_after_taken_vaccine'] = symptomsAfterTakenVaccine;
    data['household_id'] = householdId;
    data['household_uuid'] = householdUuid;
    data['is_family_member'] = isFamilyMember;
    data['user_id'] = userId;
    data['username'] = username;
    data['user_uuid'] = userUuid;
    data['address_id'] = addressId;
    data['address_uuid'] = addressUuid;
    data['is_health_worker'] = isHealthWorker;
    data['is_govt_official'] = isGovtOfficial;
    data['is_poor'] = isPoor;
    data['related_members'] = relatedMembers;
    data['mother_member_id'] = motherMemberId;
    data['mother_member_UUID'] = motherMemberUUID;
    data['has_kidney_disease'] = hasKidneyDisease;
    data['has_birth_certificate'] = hasBirthCertificate;
    data['refer_date'] = referDate;
    data['reason'] = reason;
    data['created_by_id'] = createdById;
    data['created_by_uuid'] = createdByUuid;
    data['email'] = email;
    return data;
  }

  LoggedUserDTO toLoggedUserDTO() {
    LoggedUserDTO item = LoggedUserDTO();
    item.phone = phone;
    item.userName = username;
    item.id = userId;
    item.firstName = firstNameEn;
    item.lastName = lastNameEn;

    UserProfile profile = UserProfile();
    profile.uuid = uuid;
    profile.presentAddressId = addressId;
    profile.photo = photo;
    profile.birthday = birthday;
    profile.bloodGroup = bloodGroup;
    profile.bloodGroupDTO = bloodGroupObj;
    profile.height = height;
    profile.diabetic = diabetic;
    profile.userId = userId;
    profile.phone = phone;
    profile.firstName = firstNameEn;
    profile.lastName = lastNameEn;
    profile.firstNameBn = firstNameBn;
    profile.lastNameBn = lastNameBn;
    profile.nationalId = nidNumber;
    profile.email = email;
    profile.primaryOccupation = primaryOccupation;
    profile.secondaryOccupation = secondaryOccupation;
    profile.gender = gender;
    profile.genderDTO = genderObj;
    profile.hypertensive = hypertensive;
    profile.hasCancer = hasCancer;
    profile.hasCardiovascularDisease = hasCardiovascularDisease;
    profile.hasCopd = hasCopd;
    profile.hasAsthma = hasAsthma;
    profile.hadStroke = hadStroke;
    profile.hasKidneyDisease = hasKidneyDisease;

    item.loggedUserProfile = profile;
    return item;
  }

  String getFullName() {
    return "$firstNameEn ${lastNameEn ?? ''}";
  }

  String getPhotoUrl() {
    // return "${Environment.environment?.baseUrl}$photo";
    return photo ?? '';
    // return "https://ask-mortgage-question.sarojroy.com/files/questions/image-picker-96af9434-ee13-4f50-81bb-2a4521cbd754-46982-00003ca5dcc6c835-630c46872c28b610610174.jpg";
  }

  bool isPhotoAvailable() {
    return photo != null && photo!.isNotEmpty;
  }

  static List<FamilyMember> listFromJson(list) => List<FamilyMember>.from(list.map((x) => FamilyMember.fromJson(x)));
}

const String FAMILY_MEMBER_ARGUMENT = "FAMILY_MEMBER_ARGUMENT";
