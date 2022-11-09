import 'dart:convert';

import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/family_member_otp_response.dart';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/user_dto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_cupertino_date_picker_fork/flutter_cupertino_date_picker_fork.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../../../../../../api/all_url.dart';
import '../../../../../../base/base_controller.dart';
import '../../../../../../base/base_repositroy.dart';
import '../../../../../../utils/toast_utils.dart';
import '../../../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../../domain/dto/family_member_dto.dart';
import '../../../../managefamilymember/presentation/controller/manage_family_member_controller.dart';
import '../../../presentation/view/add_family_member_page.dart';

class FamilyMemberOtpVerificationCodeController extends ManageFamilyMemberController {
  var isUserAdd = false.obs;
  var isSendOtpVisible = false.obs;
  var timerInitialized = true.obs;
  var isButtonVisible = false.obs;
  var tokenMatch = ''.obs;

  final GlobalKey<FormState> otpVerificationFormKey = GlobalKey<FormState>();

  dynamic argumentData = Get.arguments;
  var familyMemberOtpResponse = FamilyMemberOTPResponse().obs;
  var userDto = UserDTO().obs;
  MasterDataDTO? relationObject;

  var phoneNumber = '';

  var isExistingUser = '';
  FamilyMember? familyMember;
  var otp = '';

  FamilyMemberOTPResponse? familyMemberOTPResponse;

  FamilyMemberOtpVerificationCodeController({required familyMemberRepository}) : super(familyMemberRepository: familyMemberRepository);

  @override
  void onInit() {
    super.onInit();
    phoneNumber = argumentData[KEY_PHONE_NUMBER];
    familyMemberOtpResponse.value = argumentData[KEY_FAMILY_MEMBER_OTP_RESPONSE];
    isExistingUser = argumentData[KEY_IS_EXISTING_USER];
    userDto.value = argumentData[KEY_USER_DTO];
    relationObject = argumentData[KEY_RELATION_DTO];
    debugPrint(familyMemberOtpResponse.value.toString());
  }

  reSendOTP() {
    timerInitialized.value = true;
    familyMemberRepository?.getOTP(AllUrl.getFamilyMemberOTP(loggedUserDTO?.username ?? "", phoneNumber)).then((value) {
      if (value != null && value is FamilyMemberOTPResponse) {
        isSuccess.value = true;
        familyMemberOTPResponse = FamilyMemberOTPResponse(householdId: value.householdId, validUntil: value.validUntil, verificationCode: value.verificationCode);
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;
      isSendOtpVisible.value = false;
    });
  }

  otpCheck() {
    if (isLoading.isTrue) return;
    otpVerificationFormKey.currentState!.save();
    isLoading.value = true;
    if (otp == familyMemberOtpResponse.value.verificationCode || (familyMemberOTPResponse != null && otp == familyMemberOTPResponse?.verificationCode)) {
      tokenMatch.value = 'true';
      if (isExistingUser == "true") {
        familyMember = FamilyMember(
            uuid: const Uuid().v1(),
            birthday: userDto.value.birthday,
            phone: userDto.value.phone,
            hypertensive: userDto.value.hypertesive,
            diabetic: userDto.value.diabetic,
            firstNameEn: userDto.value.firstName,
            lastNameEn: userDto.value.lastName,
            firstNameBn: userDto.value.firstName,
            lastNameBn: userDto.value.lastName,
            nidNumber: userDto.value.nidNumber,
            gender: userDto.value.gender,
            bloodGroup: userDto.value.bloodGroup,
            hasHealthCard: false,
            relationWithHouseholdHead: relationObject?.value,
            householdId: familyMemberOtpResponse.value.householdId,
            educationalQualification: 17,
            primaryOccupation: 65);

        familyMemberRepository?.addFamilyMember(AllUrl.addFamilyMemberUrl(), familyMember?.toJson()).then((value) {
          if (value != null && value is FamilyMember) {
            CMEDToastUtils.showSuccessToast("${value.getFullName()} registered as a family member Successfully!");
            isUserAdd.value = true;
            getFamilyMember();
          } else {
            isUserAdd.value = false;
            CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
          }
          isLoading.value = false;
        });
      }
    } else {
      isLoading.value = false;
      tokenMatch.value = 'false';
    }
  }
}
