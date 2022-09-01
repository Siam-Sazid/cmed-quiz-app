import 'dart:convert';

import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../data/i_family_member_base_repository.dart';
import 'manage_family_member_controller.dart';

class EditFamilyMemberController extends ManageFamilyMemberController {
  dynamic argumentData = Get.arguments;
  var familyMember = FamilyMember().obs;
  final IFamilyMemberBaseRepository repository;

  late TextEditingController phoneController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  var gender;
  var relation;
  late TextEditingController ageController;

  EditFamilyMemberController({required this.repository}):super(familyMemberRepository: repository);
  FamilyMember? updateFamilyMember;

  @override
  void onInit() {
    super.onInit();
    familyMember.value = argumentData[0][FAMILY_MEMBER_ARGUMENT] as FamilyMember;
    initEditTextController();
  }

  void initEditTextController() {
    phoneController = TextEditingController(text:familyMember.value.phone);
    firstNameController = TextEditingController(text:familyMember.value.firstNameEn);
    lastNameController = TextEditingController(text:familyMember.value.lastNameEn);
    emailController = TextEditingController(text:familyMember.value.email);
    ageController = TextEditingController(text:familyMember.value.ageInText);
  }
  
  updateMember(){
    isLoading.value = true;
    updateFamilyMember = FamilyMember(
      phone: phoneController.text.toString(),
      firstNameEn: firstNameController.text.toString(),
      firstNameBn: firstNameController.text.toString(),
      lastNameEn: lastNameController.text.toString(),
      lastNameBn: lastNameController.text.toString(),
      email: emailController.text.toString(),
      hypertensive: familyMember.value.hypertensive,
      religion: familyMember.value.religion,
        disable: familyMember.value.disable,
        dead: familyMember.value.dead,
        poor: familyMember.value.poor,
        govtOfficial: familyMember.value.govtOfficial,
        deadDueToCorona: familyMember.value.deadDueToCorona,
        familyMember: familyMember.value.familyMember,
        id: familyMember.value.id,
        uuid: familyMember.value.uuid,
        userId:familyMember.value.userId,
        addressId:familyMember.value.addressId,
        userUuid: familyMember.value.userUuid,
        addressUuid : familyMember.value.addressUuid,
        babyWeight:familyMember.value.babyWeight,
        birthPlace:familyMember.value.birthPlace,
        birthRegistrationCardNo:familyMember.value.birthRegistrationCardNo,
        birthRegistrationUpdateDate:familyMember.value.birthRegistrationUpdateDate,
        birthday:familyMember.value.birthday,
        bloodGroup:familyMember.value.bloodGroup,
        coronaAffectedStatus:familyMember.value.coronaAffectedStatus,
        createdById:familyMember.value.createdById,
        createdByUuid:familyMember.value.createdByUuid,
        dateOfConception:familyMember.value.dateOfConception,
        dateOfDeath:familyMember.value.dateOfDeath,
        diabetic:familyMember.value.diabetic,
        doesEarn:familyMember.value.doesEarn,
        doesGoToProsperitySchool:familyMember.value.doesGoToProsperitySchool,
        eddDate:familyMember.value.eddDate,
        educationalInstitute:familyMember.value.educationalInstitute,
        educationalInstituteObj:familyMember.value.educationalInstituteObj,
        educationalQualification:familyMember.value.educationalQualification,
        fathersName:familyMember.value.fathersName,
        freedomFighter:familyMember.value.freedomFighter,
        gender:familyMember.value.gender,
        hadStroke:familyMember.value.hadStroke,
        hasAsthma:familyMember.value.hasAsthma,
        hasBirthCertificate:familyMember.value.hasBirthCertificate,
        hasCancer:familyMember.value.hasCancer,
        hasCardiovascularDisease:familyMember.value.hasCardiovascularDisease,
        hasCopd:familyMember.value.hasCopd,
        hasHealthCard:familyMember.value.hasHealthCard,
        hasKidneyDisease:familyMember.value.hasKidneyDisease,
        healthCardCost:familyMember.value.healthCardCost,
        healthCardExpiryDate:familyMember.value.healthCardExpiryDate,
        healthCardIssueDate:familyMember.value.healthCardIssueDate,
        healthCardNumber:familyMember.value.healthCardNumber,
        householdHead:familyMember.value.householdHead,
        householdId:familyMember.value.householdId,
        householdUuid:familyMember.value.householdUuid,
        isFamilyMember:familyMember.value.isFamilyMember,
        isGovtOfficial:familyMember.value.isGovtOfficial,
        isHealthWorker:familyMember.value.isHealthWorker,
        isPoor:familyMember.value.isPoor,
        photo:familyMember.value.photo,
        lastMeasured:familyMember.value.lastMeasured,
        lmpDate:familyMember.value.lmpDate,
        maritalStatus:familyMember.value.maritalStatus,
        maritalStatusObj:familyMember.value.maritalStatusObj,
        memberId:familyMember.value.memberId,
        monthlyIncome:familyMember.value.monthlyIncome,
        motherMemberUUID:familyMember.value.motherMemberUUID,
        motherMemberId:familyMember.value.motherMemberId,
        mothersName:familyMember.value.mothersName,
        nationality:familyMember.value.nationality,
        nidNumber:familyMember.value.nidNumber,
        oldAgePension:familyMember.value.oldAgePension,
        pregnancyIdentificationDate:familyMember.value.pregnancyIdentificationDate,
        pregnant:familyMember.value.pregnant,
        primaryOccupation:familyMember.value.primaryOccupation,
        prosperitySchoolCenterNumber:familyMember.value.prosperitySchoolCenterNumber,
        reason:familyMember.value.reason,
        referDate:familyMember.value.referDate,
        relationWithHouseholdHead:familyMember.value.relationWithHouseholdHead,
        religionObj:familyMember.value.religionObj,
        schoolGoingChildren:familyMember.value.schoolGoingChildren,
        secondaryOccupation:familyMember.value.secondaryOccupation,
        createdAt:familyMember.value.createdAt,
        lastUpdated:familyMember.value.lastUpdated,
        secondaryOccupationObj:familyMember.value.secondaryOccupationObj,
        username:familyMember.value.username,
        vaccineTakenStatus:familyMember.value.vaccineTakenStatus,
        symptomsAfterTakenVaccine:familyMember.value.symptomsAfterTakenVaccine,
    );
    var dataToSend = jsonEncode(updateFamilyMember);
    familyMemberRepository?.updateFamilyMember(AllUrl.updateFamilyMemberUrl(familyMember.value.id!), dataToSend).then((value){
      if(value != null && value is FamilyMember){
        isSuccess.value = true;
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;

      }

    );
  }
}
