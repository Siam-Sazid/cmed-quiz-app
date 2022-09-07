import 'dart:convert';

import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/family_member_otp_response.dart';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/user_dto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_cupertino_date_picker_fork/flutter_cupertino_date_picker_fork.dart';
import 'package:get/get.dart';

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
  var tokenMatch = ''.obs;

  final GlobalKey<FormState> otpVerificationFormKey = GlobalKey<FormState>();
  late TextEditingController otpControllerOne;
  late TextEditingController otpControllerTwo;
  late TextEditingController otpControllerThree;
  late TextEditingController otpControllerFour;
  late TextEditingController otpControllerFive;
  late TextEditingController otpControllerSix;


  dynamic argumentData = Get.arguments;
  var familyMemberOtpResponse = FamilyMemberOTPResponse().obs;
  var userDto = UserDTO().obs;
  MasterDataDTO? relationObject;

  var phoneNumber;
  var houseHoldId;
  var isExistingUser = '';
  FamilyMember? familyMember;

  FamilyMemberOTPResponse? familyMemberOTPResponse;
  FamilyMemberOtpVerificationCodeController({required familyMemberRepository}) : super(familyMemberRepository: familyMemberRepository);



  @override
  void onInit() {
    super.onInit();
    otpControllerOne = TextEditingController();
    otpControllerTwo = TextEditingController();
    otpControllerThree = TextEditingController();
    otpControllerFour = TextEditingController();
    otpControllerFive = TextEditingController();
    otpControllerSix = TextEditingController();
    phoneNumber = argumentData[KEY_PHONE_NUMBER];
    familyMemberOtpResponse.value = argumentData[KEY_FAMILY_MEMBER_OTP_RESPONSE];
    isExistingUser = argumentData[KEY_IS_EXISTING_USER];
    userDto.value = argumentData[KEY_USER_DTO];
    relationObject = argumentData[KEY_RELATION_DTO];
    debugPrint(familyMemberOtpResponse.value.toString());
    houseHoldId = familyMemberOtpResponse.value.householdId;
  }

  reSendOTP(){
    familyMemberRepository?.getOTP(AllUrl.getFamilyMemberOTP(loggedUserDTO?.username ?? "", phoneNumber)).then((value) {
      if (value != null && value is FamilyMemberOTPResponse) {
        isSuccess.value = true;
        familyMemberOTPResponse = FamilyMemberOTPResponse(
            householdId: value.householdId,
            validUntil: value.validUntil,
            verificationCode: value.verificationCode);
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;
    });
  }
  otpCheck() {
    var token = otpControllerOne.text.trim() + otpControllerTwo.text.trim() + otpControllerThree.text.trim() + otpControllerFour.text.trim() + otpControllerFive.text.trim() + otpControllerSix.text.trim();
    if(token == familyMemberOtpResponse.value.verificationCode || (familyMemberOTPResponse!= null && token == familyMemberOTPResponse?.verificationCode)){
      tokenMatch.value = 'true';
      if(isExistingUser == "true"){
        familyMember = FamilyMember(
          id: userDto.value.id,
          // userId: userDto.value.id,
          userUuid: userDto.value.uuid,
          phone: userDto.value.phone,
            firstNameEn: userDto.value.firstName,
            firstNameBn:userDto.value.firstName,
            lastNameEn: userDto.value.lastName,
            lastNameBn: userDto.value.lastName,
            birthday: userDto.value.birthday,
            gender: userDto.value.gender,
            bloodGroup: userDto.value.bloodGroup,
            username:userDto.value.phone,
            hasHealthCard: false,
            relationWithHouseholdHead: relationObject?.value,
            householdId: houseHoldId,
            educationalQualification: 17, // (required) others = 17
            primaryOccupation: 65

        );
        var dataToSend = jsonEncode(familyMember);
        familyMemberRepository?.addFamilyMember(AllUrl.addFamilyMemberUrl(),dataToSend).then((value) {
          if (value != null && value is FamilyMember) {
            isUserAdd.value = true;
          } else {
            isUserAdd.value = false;
            CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
          }
          isLoading.value = false;
        });
      }


    }
    else {
      tokenMatch.value = 'false';
    }
    if (isLoading.isTrue) return;
    otpVerificationFormKey.currentState!.save();
    isLoading.value = true;
  }


}
