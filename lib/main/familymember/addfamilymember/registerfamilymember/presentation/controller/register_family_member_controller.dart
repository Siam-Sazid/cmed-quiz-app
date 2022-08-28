import 'dart:convert';
import 'dart:ffi';

import 'package:cmed_user_app_flutter/main/auth/signup/domain/sign_up_dto.dart';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/family_member_otp_response.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../api/all_url.dart';
import '../../../../../../utils/toast_utils.dart';
import '../../../../domain/dto/family_member_dto.dart';
import '../../../../managefamilymember/presentation/controller/manage_family_member_controller.dart';

class RegisterFamilyMemberController extends ManageFamilyMemberController {


  final GlobalKey<FormState> registerFamilyMemberFormKey =
      GlobalKey<FormState>();
  late TextEditingController phoneNumController;

  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController dobController;
  late TextEditingController ymdController;
  late TextEditingController genderController;
  late TextEditingController bloodGroupController;
  late TextEditingController diabeticController;
  late TextEditingController hypertesiveController;
  late TextEditingController yearController;
  late TextEditingController monthController;
  late TextEditingController dayController;
  FamilyMember? familyMember;
  var familyMemberOtpResponse = FamilyMemberOTPResponse().obs;

  var phoneNumber;
  var houseHoldId;
  var userId = '';
  var password = '';
  var firstName = '';
  var lastName = '';
  var diabetic;

  var gender;

  var bloodGroup;

  var hypertesive;

  var birthdate;
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;
  dynamic argumentData = Get.arguments;

  RegisterFamilyMemberController({required familyMemberRepository})
      : super(familyMemberRepository: familyMemberRepository);

  @override
  void onInit() {
    super.onInit();
    phoneNumber = argumentData['phoneNumber'];
    houseHoldId = argumentData['houseHoldId'];
    phoneNumController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    diabeticController = TextEditingController();
    dobController = TextEditingController();
    yearController = TextEditingController();
    monthController = TextEditingController();
    dayController = TextEditingController();
  }

  registerFamilyMember() {
    familyMember = FamilyMember(
        phone: phoneNumber.text.toString(),
        firstNameEn: firstNameController.text.trim(),
        firstNameBn: firstNameController.text.trim(),
        lastNameEn: lastNameController.text.trim(),
        lastNameBn: lastNameController.text.trim(),
        birthday: 157838713600,
        gender: gender,
        bloodGroup: bloodGroup,
        //username: phoneNumController.text.trim(),
        hasHealthCard: false,
        relationWithHouseholdHead: 1,
        householdId: houseHoldId,
        educationalQualification: 17, // (required) others = 17
        primaryOccupation: 65 // (required) others skilled = 65

        );
    familyMember?.diabetic = (diabetic == 1 ? true : false);
    familyMember?.hypertensive = (hypertesive == 1 ? true : false);
    var dataToSend = jsonEncode(familyMember);

    if (isLoading.isTrue) return;
    final isValid = registerFamilyMemberFormKey.currentState!.validate();
    if (!isValid) return;
    registerFamilyMemberFormKey.currentState!.save();
    isLoading.value = true;
    familyMemberRepository?.addFamilyMember(AllUrl.addFamilyMemberUrl(),dataToSend).then((value) {
      if (value != null && value is FamilyMember) {
        isSuccess.value = true;
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;
    });
  }

  String? validatePhoneNumber(String value) {
    if (!GetUtils.isPhoneNumber(value)) {
      return '';
    }
    return null;
  }

  String? firstNameIsEmpty(String value) {
    if (value == null || value.isEmpty) {
      return 'error_massage_for_first_name'.tr;
    }
    return null;
  }

  String? lastNameIsEmpty(String value) {
    if (value == null || value.isEmpty) {
      return 'error_massage_for_last_name'.tr;
    }
    return null;
  }

  String? yearIsEmpty(String value) {
    if (value == null || value.isEmpty) {
      return 'error_massage_for_Year'.tr;
    }
    return null;
  }

  String? validatePassword(String value) {
    if (value.length < 6) {
      return 'error_message_invalid_password'.tr;
    }
    return null;
  }

  @override
  void onClose() {
    super.onClose();
    firstNameController.dispose();
    lastNameController.dispose();
  }
}
