import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/symptoms_after_taken_vaccine_dto.dart';

import '../../../../env/environment.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import 'disability_dto.dart';

class FamilyMember {
  int? userId;
  int? addressId;
  String? userUuid;
  String? addressUuid;
  double? babyWeight;
  String? birthPlace;
  String? birthRegistrationCardNo;
  int? birthRegistrationUpdateDate;
  int? birthday;
  int? bloodGroup;
  MasterDataDTO? bloodGroupObj;
  bool? coronaAffectedStatus;
  int? createdById;
  String? createdByUuid;
  int? dateOfConception;
  int? dateOfDeath;
  bool? dead;
  bool? deadDueToCorona;
  bool? diabetic;
  List<DisabilityDTO>? disabilities;
  bool? disable;
  bool? doesEarn;
  bool? doesGoToProsperitySchool;
  int? eddDate;
  int? educationalInstitute;
  MasterDataDTO? educationalInstituteObj;
  int? educationalQualification;
  MasterDataDTO? educationalQualificationObj;
  String? email;
  bool? familyMember;
  String? fathersName;
  String? firstNameBn;
  String? firstNameEn;
  bool? freedomFighter;
  int? gender;
  MasterDataDTO? genderObj;
  bool? govtOfficial;
  bool? hadStroke;
  bool? hasAsthma;
  bool? hasBirthCertificate;
  bool? hasCancer;
  bool? hasCardiovascularDisease;
  bool? hasCopd;
  bool? hasHealthCard;
  bool? hasKidneyDisease;
  double? healthCardCost;
  int? healthCardExpiryDate;
  int? healthCardIssueDate;
  int? healthCardNumber;
  bool? householdHead;
  int? householdId;
  String? householdUuid;
  bool? hypertensive;
  int? id;
  bool? isDeadDueToCorona;
  bool? isFamilyMember;
  bool? isGovtOfficial;
  bool? isHealthWorker;
  bool? isPoor;
  String? photo;
  int? lastMeasured;
  String? lastNameBn;
  String? lastNameEn;
  int? lmpDate;
  int? maritalStatus;
  MasterDataDTO? maritalStatusObj;
  String? memberId;
  int? monthlyIncome;
  String? motherMemberUUID;
  int? motherMemberId;
  String? mothersName;
  String? nationality;
  String? nidNumber;
  bool? oldAgePension;
  String? phone;
  bool? poor;
  int? pregnancyIdentificationDate;
  bool? pregnant;
  int? primaryOccupation;
  MasterDataDTO? primaryOccupationObj;
  int? prosperitySchoolCenterNumber;
  String? reason;
  int? referDate;
  List<MasterDataDTO>? relatedMembers;
  int? relationWithHouseholdHead;
  MasterDataDTO? relationWithHouseholdHeadObj;
  int? religion;
  MasterDataDTO? religionObj;
  bool? schoolGoingChildren;
  int? secondaryOccupation;
  int? createdAt;
  int? lastUpdated;
  MasterDataDTO? secondaryOccupationObj;
  List<SymptomsAfterTakenVaccine>? symptomsAfterTakenVaccine;
  String? username;
  String? uuid;
  bool? vaccineTakenStatus;
  String? ageInText;

  FamilyMember(
      {this.ageInText,
      this.userId,
      this.addressId,
      this.userUuid,
      this.addressUuid,
      this.babyWeight,
      this.birthPlace,
      this.birthRegistrationCardNo,
      this.birthRegistrationUpdateDate,
      this.birthday,
      this.bloodGroup,
      this.bloodGroupObj,
      this.coronaAffectedStatus,
      this.createdById,
      this.createdByUuid,
      this.dateOfConception,
      this.dateOfDeath,
      this.dead,
      this.deadDueToCorona,
      this.diabetic,
      this.disabilities,
      this.disable,
      this.doesEarn,
      this.doesGoToProsperitySchool,
      this.eddDate,
      this.educationalInstitute,
      this.educationalInstituteObj,
      this.educationalQualification,
      this.educationalQualificationObj,
      this.email,
      this.familyMember,
      this.fathersName,
      this.firstNameBn,
      this.firstNameEn,
      this.freedomFighter,
      this.gender,
      this.genderObj,
      this.govtOfficial,
      this.hadStroke,
      this.hasAsthma,
      this.hasBirthCertificate,
      this.hasCancer,
      this.hasCardiovascularDisease,
      this.hasCopd,
      this.hasHealthCard,
      this.hasKidneyDisease,
      this.healthCardCost,
      this.healthCardExpiryDate,
      this.healthCardIssueDate,
      this.healthCardNumber,
      this.householdHead,
      this.householdId,
      this.householdUuid,
      this.hypertensive,
      this.id,
      this.isDeadDueToCorona,
      this.isFamilyMember,
      this.isGovtOfficial,
      this.isHealthWorker,
      this.isPoor,
      this.photo,
      this.lastMeasured,
      this.lastNameBn,
      this.lastNameEn,
      this.lmpDate,
      this.maritalStatus,
      this.maritalStatusObj,
      this.memberId,
      this.monthlyIncome,
      this.motherMemberUUID,
      this.motherMemberId,
      this.mothersName,
      this.nationality,
      this.nidNumber,
      this.oldAgePension,
      this.phone,
      this.poor,
      this.pregnancyIdentificationDate,
      this.pregnant,
      this.primaryOccupation,
      this.primaryOccupationObj,
      this.prosperitySchoolCenterNumber,
      this.reason,
      this.referDate,
      this.relatedMembers,
      this.relationWithHouseholdHead,
      this.relationWithHouseholdHeadObj,
      this.religion,
      this.religionObj,
      this.schoolGoingChildren,
      this.secondaryOccupation,
      this.createdAt,
      this.lastUpdated,
      this.secondaryOccupationObj,
      this.symptomsAfterTakenVaccine,
      this.username,
      this.uuid,
      this.vaccineTakenStatus});

  FamilyMember.fromJson(Map<String, dynamic> json) {
    hypertensive = json['hypertensive'];
    religion = json['religion'];
    disable = json['disable'];
    if (json['disabilities'] != null) {
      disabilities = <DisabilityDTO>[];
      json['disabilities'].forEach((v) {
        disabilities!.add(DisabilityDTO.fromJson(v));
      });
    }
    dead = json['dead'];
    poor = json['poor'];
    govtOfficial = json['govtOfficial'];
    deadDueToCorona = json['deadDueToCorona'];
    familyMember = json['familyMember'];
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    memberId = json['member_id'];
    babyWeight = json['baby_weight'];
    pregnant = json['pregnant'];
    lastMeasured = json['last_measured'];
    firstNameBn = json['first_name_bn'];
    lastNameBn = json['last_name_bn'];
    firstNameEn = json['first_name_en'];
    lastNameEn = json['last_name_en'];
    fathersName = json['fathers_name'];
    mothersName = json['mothers_name'];
    nidNumber = json['nid_number'];
    birthRegistrationCardNo = json['birth_registration_card_no'];
    birthRegistrationUpdateDate = json['birth_registration_update_date'];
    nationality = json['nationality'];
    birthPlace = json['birth_place'];
    phone = json['phone'];
    birthday = json['birthday'];
    householdHead = json['household_head'];
    hasCardiovascularDisease = json['has_cardiovascular_disease'];
    hadStroke = json['had_stroke'];
    hasCancer = json['has_cancer'];
    hasCopd = json['has_copd'];
    diabetic = json['diabetic'];
    hasAsthma = json['has_asthma'];

    relationWithHouseholdHead = json['relation_with_household_head'];
    relationWithHouseholdHeadObj =
        json['relation_with_household_head_obj'] != null
            ? MasterDataDTO.fromJson(json['relation_with_household_head_obj'])
            : null;

    gender = json['gender'];
    genderObj = json['gender_obj'] != null
        ? MasterDataDTO.fromJson(json['gender_obj'])
        : null;

    bloodGroup = json['blood_group'];
    bloodGroupObj = json['blood_group_obj'] != null
        ? MasterDataDTO.fromJson(json['blood_group_obj'])
        : null;

    maritalStatus = json['marital_status'];
    maritalStatusObj = json['marital_status_obj'] != null
        ? MasterDataDTO.fromJson(json['marital_status_obj'])
        : null;

    religionObj = json['religion_obj'] != null
        ? MasterDataDTO.fromJson(json['religion_obj'])
        : null;

    educationalQualification = json['educational_qualification'];
    educationalQualificationObj = json['educational_qualification_obj'] != null
        ? MasterDataDTO.fromJson(json['educational_qualification_obj'])
        : null;

    educationalInstitute = json['educational_institute'];
    educationalInstituteObj = json['educational_institute_obj'] != null
        ? MasterDataDTO.fromJson(json['educational_institute_obj'])
        : null;

    primaryOccupation = json['primary_occupation'];
    primaryOccupationObj = json['primary_occupation_obj'] != null
        ? MasterDataDTO.fromJson(json['primary_occupation_obj'])
        : null;

    secondaryOccupation = json['secondary_occupation'];
    secondaryOccupationObj = json['secondary_occupation_obj'] != null
        ? MasterDataDTO.fromJson(json['secondary_occupation_obj'])
        : null;

    hasHealthCard = json['has_health_card'];
    healthCardIssueDate = json['health_card_issue_date'];
    healthCardExpiryDate = json['health_card_expiry_date'];
    dateOfConception = json['date_of_conception'];
    freedomFighter = json['freedom_fighter'];
    dateOfDeath = json['date_of_death'];
    schoolGoingChildren = json['school_going_children'];
    doesGoToProsperitySchool = json['does_go_to_prosperity_school'];
    prosperitySchoolCenterNumber = json['prosperity_school_center_number'];
    coronaAffectedStatus = json['corona_affected_status'];
    vaccineTakenStatus = json['vaccine_taken_status'];

    if (json['symptoms_after_taken_vaccine'] != null) {
      symptomsAfterTakenVaccine = <SymptomsAfterTakenVaccine>[];
      json['symptoms_after_taken_vaccine'].forEach((v) {
        symptomsAfterTakenVaccine!.add(SymptomsAfterTakenVaccine.fromJson(v));
      });
    }

    isDeadDueToCorona = json['is_dead_due_to_corona'];
    oldAgePension = json['old_age_pension'];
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
    healthCardNumber = json['health_card_number'];
    motherMemberId = json['mother_member_id'];
    motherMemberUUID = json['mother_member_UUID'];
    healthCardCost = json['health_card_cost'];
    hasKidneyDisease = json['has_kidney_disease'];
    doesEarn = json['does_earn'];
    monthlyIncome = json['monthly_income'];
    hasBirthCertificate = json['has_birth_certificate'];
    lmpDate = json['lmp_date'];
    pregnancyIdentificationDate = json['pregnancy_identification_date'];
    eddDate = json['edd_date'];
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
    data['disable'] = disable;
    data['disabilities'] = disabilities;
    data['dead'] = dead;
    data['poor'] = poor;
    data['govtOfficial'] = govtOfficial;
    data['deadDueToCorona'] = deadDueToCorona;
    data['familyMember'] = familyMember;
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['member_id'] = memberId;
    data['baby_weight'] = babyWeight;
    data['pregnant'] = pregnant;
    data['last_measured'] = lastMeasured;
    data['first_name_bn'] = firstNameBn;
    data['last_name_bn'] = lastNameBn;
    data['first_name_en'] = firstNameEn;
    data['last_name_en'] = lastNameEn;
    data['fathers_name'] = fathersName;
    data['mothers_name'] = mothersName;
    data['nid_number'] = nidNumber;
    data['birth_registration_card_no'] = birthRegistrationCardNo;
    data['birth_registration_update_date'] = birthRegistrationUpdateDate;
    data['nationality'] = nationality;
    data['birth_place'] = birthPlace;
    data['phone'] = phone;
    data['photo'] = photo;
    data['birthday'] = birthday;
    data['household_head'] = householdHead;
    data['has_cardiovascular_disease'] = hasCardiovascularDisease;
    data['had_stroke'] = hadStroke;
    data['has_cancer'] = hasCancer;
    data['has_copd'] = hasCopd;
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
    data['health_card_issue_date'] = healthCardIssueDate;
    data['health_card_expiry_date'] = healthCardExpiryDate;
    data['date_of_conception'] = dateOfConception;
    data['freedom_fighter'] = freedomFighter;
    data['date_of_death'] = dateOfDeath;
    data['school_going_children'] = schoolGoingChildren;
    data['does_go_to_prosperity_school'] = doesGoToProsperitySchool;
    data['prosperity_school_center_number'] = prosperitySchoolCenterNumber;
    data['corona_affected_status'] = coronaAffectedStatus;
    data['vaccine_taken_status'] = vaccineTakenStatus;
    data['symptoms_after_taken_vaccine'] = symptomsAfterTakenVaccine;
    data['is_dead_due_to_corona'] = isDeadDueToCorona;
    data['old_age_pension'] = oldAgePension;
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
    data['health_card_number'] = healthCardNumber;
    data['mother_member_id'] = motherMemberId;
    data['mother_member_UUID'] = motherMemberUUID;
    data['health_card_cost'] = healthCardCost;
    data['has_kidney_disease'] = hasKidneyDisease;
    data['does_earn'] = doesEarn;
    data['monthly_income'] = monthlyIncome;
    data['has_birth_certificate'] = hasBirthCertificate;
    data['lmp_date'] = lmpDate;
    data['pregnancy_identification_date'] = pregnancyIdentificationDate;
    data['edd_date'] = eddDate;
    data['refer_date'] = referDate;
    data['reason'] = reason;
    data['created_by_id'] = createdById;
    data['created_by_uuid'] = createdByUuid;
    data['email'] = email;
    return data;
  }

  LoggedUserDTO toLoggedUserDTO(){
    LoggedUserDTO item = LoggedUserDTO();
    item.phone = phone;
    item.userName = username;
    item.id = userId;
    item.firstName = firstNameEn;
    item.lastName = lastNameEn;

    UserProfile profile = UserProfile();
    profile.presentAddressId = addressId;
    profile.photo = photo;
    profile.birthday = birthday;
    profile.bloodGroup = bloodGroup;
    profile.bloodGroupDTO = bloodGroupObj;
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
    item.loggedUserProfile =  profile;
    return item;
  }

  String getFullName() {
    return "$firstNameEn ${lastNameEn ?? ''}";
  }

  String getPhotoUrl() {
    // return "${Environment.environment?.baseUrl}$photo";
    return photo??'';
    // return "https://ask-mortgage-question.sarojroy.com/files/questions/image-picker-96af9434-ee13-4f50-81bb-2a4521cbd754-46982-00003ca5dcc6c835-630c46872c28b610610174.jpg";
  }

  bool isPhotoAvailable(){
    return photo!=null && photo!.isNotEmpty;
  }

  static List<FamilyMember> listFromJson(list) =>
      List<FamilyMember>.from(list.map((x) => FamilyMember.fromJson(x)));
}
const String FAMILY_MEMBER_ARGUMENT = "FAMILY_MEMBER_ARGUMENT";