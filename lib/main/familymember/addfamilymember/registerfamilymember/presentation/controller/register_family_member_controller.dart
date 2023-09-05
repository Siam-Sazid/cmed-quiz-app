import 'dart:convert';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/family_member_otp_response.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/data/telemedicine_repository.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../../../../../../api/all_url.dart';
import '../../../../../../api/api_constant.dart';
import '../../../../../../enum/gender_enum.dart';
import '../../../../../../utils/toast_utils.dart';
import '../../../../../../utils/utils.dart';
import '../../../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../../../telemedicine/domain/dto/company_dto.dart';
import '../../../../../useractivity/domain/data/user_activity_repository.dart';
import '../../../../../useractivity/domain/dto/user_activity.dart';
import '../../../../domain/dto/family_member_dto.dart';
import '../../../../managefamilymember/presentation/controller/manage_family_member_controller.dart';
import '../../../presentation/view/add_family_member_page.dart';

class RegisterFamilyMemberController extends ManageFamilyMemberController {
  final GlobalKey<FormState> registerFamilyMemberFormKey = GlobalKey<FormState>();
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

  var bloodGroup = MasterDataDTO().obs;
  List<MasterDataDTO> genderList = [];
  var gender = MasterDataDTO().obs;
  MasterDataDTO? relationObject;

  DateTime? birthDate;
  var isTermConditionAccepted = false.obs;

  var phoneNumber;
  var houseHoldId;
  var userId = '';
  var password = '';
  var firstName = '';
  var lastName = '';
  var diabetic = 0;
  var hypertensive = 0;

  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  dynamic argumentData = Get.arguments;

  RegisterFamilyMemberController({required familyMemberRepository}) : super(familyMemberRepository: familyMemberRepository);

  @override
  void onInit() {
    super.onInit();
    phoneNumber = argumentData[KEY_PHONE_NUMBER];
    houseHoldId = argumentData[KEY_HOUSEHOLD_ID];
    relationObject = argumentData[KEY_RELATION_DTO];
    _generateGenderList();
    phoneNumController = TextEditingController(text: phoneNumber);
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

  _generateGenderList() {
    try {
      for (GenderEnum g in GenderEnum.values) {
        genderList.add(MasterDataDTO(value: g.value, labelEn: g.genderFull, labelBn: g.genderFullBn, isSelected: false));
      }
    } catch (e) {
      debugPrint("e:$e");
    }
  }

  String getBirthDateHint(){

    return _getFormattedDate(birthDate);
  }

  String _getFormattedDate(DateTime? dateTime) {
    if(dateTime==null){return 'label_date_of_birth'.tr;}
    else {return formatDate(dateTime, [dd, ' ', M, ' ', yyyy]);}
  }

  registerFamilyMember() {
    sendUserActivity();
    familyMember = FamilyMember(
        uuid: const Uuid().v1(),
        phone: phoneNumController.text.toString(),
        firstNameEn: firstNameController.text.trim(),
        firstNameBn: firstNameController.text.trim(),
        lastNameEn: lastNameController.text.trim(),
        lastNameBn: lastNameController.text.trim(),
        birthday: birthDate?.millisecondsSinceEpoch,
        gender: gender.value.value,
        bloodGroup: bloodGroup.value.value,
        hasHealthCard: false,
        relationWithHouseholdHead: relationObject?.value,
        householdId: houseHoldId,
        educationalQualification: 17,
        // (required) others = 17
        primaryOccupation: 65 // (required) others skilled = 65

        );
    familyMember?.diabetic = (diabetic == 1 ? true : false);
    familyMember?.hypertensive = (hypertensive == 1 ? true : false);
    var dataToSend = jsonEncode(familyMember);

    if (isLoading.isTrue) return;
    final isValid = registerFamilyMemberFormKey.currentState!.validate();
    if (!isValid) return;
    registerFamilyMemberFormKey.currentState!.save();

    if (birthDate == null) {
      CMEDToastUtils.showErrorToast('Please select birth day.');
      return;
    }

    if (gender.value.value == null) {
      CMEDToastUtils.showErrorToast('Please select gender.');
      return;
    }

    if (bloodGroup.value.value == null) {
      CMEDToastUtils.showErrorToast('Please select blood group.');
      return;
    }

    isLoading.value = true;
    familyMemberRepository?.addFamilyMember(AllUrl.addFamilyMemberUrl(), dataToSend).then((value) {
      if (value != null && value is FamilyMember) {
        CMEDToastUtils.showSuccessToast("${value.getFullName()} registered as a family member Successfully!");
        isSuccess.value = true;
        getFamilyMember();
      } else if (value != null && value is int && value == ApiConstant.RESPONSE_CODE_ALREADY_EXIST) {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_message_user_already_registered_with_this_phone_number'.tr);
      } else {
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

  String? firstNameIsEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return 'error_massage_for_first_name'.tr;
    }
    return null;
  }

  String? lastNameIsEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return 'error_massage_for_last_name'.tr;
    }
    return null;
  }

  String? yearIsEmpty(String? value) {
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

  sendUserActivity() {
    Get.find<TelemedicineRepository>().getCompanies(AllUrl.geCompaniesUrl(loggedUserDTO?.id)).then((value)=>{
      if (value != null) {
        Get.find<UserActivityRepository>().sendData(
            AllUrl.sendUserActivityUrl(loggedUserDTO?.id),
            UserActivity(
                appUserId: loggedUserDTO?.id,
                memberId: currentSelectedUser.value.id != loggedUserDTO?.id ? currentSelectedUser.value.id : null,
                companyId: value.where((element) => element.companyId != null).map((e) => e.companyId!).toList(),
                isUsedApp: true,
                platform: Utils.getPlatformName()
            ).toJson()
        ),
      }
    });
  }
}
