import 'dart:convert';

import 'package:cmed_user_app_flutter/main/auth/signup/data/sign_up_repository.dart';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/presentation/view/add_family_member_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jwt_decode/jwt_decode.dart';

import '../../../../../api/all_url.dart';
import '../../../../../api/api_constant.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../prefkey/pref_key.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../login/domain/dto/login_response_dto.dart';
import '../../../login/domain/dto/user_dto.dart';
import '../../../signup/domain/sign_up_dto.dart';

class VerificationCodeController extends IBaseController {
  var isSendOtpVisible = false.obs;
  var isButtonVisible = false.obs;
  final IBaseRepository repository;
  final SignUpRepository signUpRepository;

  final GlobalKey<FormState> otpVerificationFormKey = GlobalKey<FormState>();

  dynamic argumentData = Get.arguments;
  var signUpDto = SignUpDTO().obs;
  var signUpDTO = SignUpDTO();
  var phoneNumber;
  var otp;

  VerificationCodeController({required this.repository, required this.signUpRepository});

  @override
  void onInit() {
    super.onInit();

    phoneNumber = argumentData[KEY_PHONE_NUMBER];
    signUpDto.value = argumentData[KEY_SIGNUP_DTO];
    debugPrint(signUpDto.value.toString());
  }

  sendOTPagain() {
    signUpRepository.receiveData(AllUrl.getOTP(phoneNumber.text.trim())).then((value) {
      if (value != null && value is String) {
        isSuccess.value = true;
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;
    });
  }

  registerUser() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    // repository.receiveData(AllUrl.getOTPVerify(phoneNumber.value.text,otp)).then((value) {

    // if (value != null && value is bool && value == true) {
    repository.sendData(AllUrl.getSignUpUrl(otp), signUpDto.toJson()).then((value) {
      if (value != null && value is LoginResponseDTO) {
          _setPreferenceData(value);
          isSuccess.value = true;
          CMEDToastUtils.showErrorToast('title_sign_up_success'.tr);
      } else if (value!=null) {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_message_otp_dose_not_match'.tr);
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_message_otp_dose_not_match'.tr);
        // CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;
    });

    isLoading.value = false;
  }

  // else {
  //   isSuccess.value = false;
  //   CMEDToastUtils.showErrorToast('error_message_otp_dose_not_match'.tr);
  // }
  //   isLoading.value = false;
  // // }
  // );

  // }

  void _setPreferenceData(LoginResponseDTO responseDTO) {
    getStorage.write(PrefKey.keyIsLoggedIn, true);
    getStorage.write(PrefKey.keyAccessToken, responseDTO.accessToken);
    getStorage.write(PrefKey.keyRefreshToken, responseDTO.refreshToken);
    LoggedUserDTO? loggedUserDTO = LoggedUserDTO.fromJson(Jwt.parseJwt(responseDTO.accessToken ?? ''));
    loggedUserDTO.loggedUserProfile = responseDTO.loggedUserProfile;
    getStorage.write(PrefKey.keyLoggedUserDTO, loggedUserDTO.toJson());
    getStorage.write(PrefKey.keySelectedUserDTO, loggedUserDTO.toJson());
    if (responseDTO.loggedUserProfile != null) {
      getStorage.write(PrefKey.keySelectedUserProfileDTO, responseDTO.loggedUserProfile?.toJson());
    }
  }
}
