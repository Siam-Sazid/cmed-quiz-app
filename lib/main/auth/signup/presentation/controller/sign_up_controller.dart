import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:cmed_user_app_flutter/main/auth/signup/domain/sign_up_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../enum/blood_group_enum.dart';
import '../../../../../enum/gender_enum.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../../masterdata/domain/dto/master_data_dto.dart';

class SignUpController extends IBaseController {
  final IBaseRepository repository;

  var signUpDto = SignUpDTO().obs;

  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();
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
  late TextEditingController hypertensiveController;
  late TextEditingController yearController;
  late TextEditingController monthController;
  late TextEditingController dayController;

  List<MasterDataDTO> bloodGroupList = [];
  var bloodGroup = MasterDataDTO().obs;

  List<MasterDataDTO> genderList = [];
  var gender = MasterDataDTO().obs;

  var isTermConditionAccepted = false.obs;

  SignUpDTO? signUpDTO;
  var userId = '';
  var password = '';
  var firstName = '';
  var lastName = '';
  int diabetic = 0;
  int hypertensive = 0;

  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  DateTime? birthDate;

  SignUpController({required this.repository});

  @override
  void onInit() {
    super.onInit();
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
    _generateGenderList();
    _generateBloodGroupList();
  }

  _generateBloodGroupList() {
    bloodGroupList.clear();
    try {
      for (BloodGroupEnum b in BloodGroupEnum.values) {
        bloodGroupList.add(MasterDataDTO(
            value: b.value, labelEn: b.nameEn, labelBn: b.nameBn, isSelected: false));
      }
    } catch (e) {
      debugPrint("e:$e");
    }
  }

  setSelectedBloodGroup(MasterDataDTO dto) {
    bloodGroup.value = dto;
    for (MasterDataDTO m in bloodGroupList) {
      if (m.value == dto.value) {
        m.isSelected = true;
        return;
      }
    }
  }

  _generateGenderList() {
    genderList.clear();
    try {
      for (GenderEnum g in GenderEnum.values) {
        genderList.add(MasterDataDTO(
            value: g.value, labelEn: g.genderFull, labelBn: g.genderFullBn, isSelected: false));
      }
    } catch (e) {
      debugPrint("e:$e");
    }
  }

  setSelectedGender(MasterDataDTO dto) {
    gender.value = dto;
    for (MasterDataDTO m in genderList) {
      if (m.value == dto.value) {
        m.isSelected = true;
        return;
      }
    }
  }

  getOtp() {
    signUpDTO = SignUpDTO(
      phone: phoneNumController.text.trim(),
      password: passwordController.text.trim(),
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      birthday: birthDate?.millisecondsSinceEpoch,
      gender: gender.value.value,
      bloodGroup: bloodGroup.value.value,
      role: "user",
      username: phoneNumController.text.trim(),
    );
    signUpDTO?.diabetic = (diabetic == 1 ? true : false);

    if (hypertensive == 1) {
      signUpDTO?.hypertensive = (hypertensive == 1 ? true : false);
    }

    if (isLoading.isTrue) return;
    final isValid = signUpFormKey.currentState!.validate();
    if (!isValid) return;
    signUpFormKey.currentState!.save();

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

    repository
        .receiveData(AllUrl.getOTP(phoneNumController.text.trim()))
        .then((value) {
      if (value == null) {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
        return;
      }
      if (value is int && value == ApiConstant.RESPONSE_CODE_OK) {
        isSuccess.value = true;
      } else {
        isSuccess.value = false;
        if (value is int && value == ApiConstant.RESPONSE_CODE_ALREADY_EXIST) {
          CMEDToastUtils.showErrorToast(
              'error_message_user_already_registered_with_this_phone_number'
                  .tr);
        } else {
          CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
        }
      }
      isLoading.value = false;
    });
  }

  String? validatePhoneNumber(String value) {
    if (!GetUtils.isPhoneNumber(value)) {
      return 'error_message_invalid_phone'.tr;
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
    phoneNumController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    isSuccess.value = false;
  }
}
