import 'dart:convert';

import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/presentation/view/add_family_member_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:jwt_decode/jwt_decode.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../prefkey/pref_key.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../login/domain/dto/login_response_dto.dart';
import '../../../login/domain/dto/user_dto.dart';
import '../../../signup/domain/sign_up_dto.dart';

class VerificationCodeController extends IBaseController {
  var isLoggedIn = false.obs;
  var isSendOtpVisible = false.obs;
  final IBaseRepository repository;

  final GlobalKey<FormState> otpVerificationFormKey = GlobalKey<FormState>();

  late TextEditingController otpControllerOne;

  late TextEditingController otpControllerTwo;

  late TextEditingController otpControllerThree;

  late TextEditingController otpControllerFour;

  late TextEditingController otpControllerFive;

  late TextEditingController otpControllerSix;

  dynamic argumentData = Get.arguments;
  var signUpDto = SignUpDTO().obs;
  var signUpDTO = SignUpDTO();
  var phoneNumber;

  VerificationCodeController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    otpControllerOne = TextEditingController();
    otpControllerTwo = TextEditingController();
    otpControllerThree = TextEditingController();
    otpControllerFour = TextEditingController();
    otpControllerFive = TextEditingController();
    otpControllerSix = TextEditingController();
    phoneNumber =argumentData[KEY_PHONE_NUMBER];
    signUpDto.value = argumentData[KEY_SIGNUP_DTO];
    debugPrint(signUpDto.value.toString());
  }

  registerUser() {
    var dataToSend = jsonEncode(signUpDto.value);
    var token = otpControllerOne.text.trim() +
        otpControllerTwo.text.trim() +
        otpControllerThree.text.trim() +
        otpControllerFour.text.trim() +
        otpControllerFive.text.trim() +
        otpControllerSix.text.trim();
    if (isLoading.isTrue) return;
    otpVerificationFormKey.currentState!.save();
    isLoading.value = true;
    repository.sendData(AllUrl.getSignUpUrl(token), dataToSend).then((value) {
      if (value != null && value is LoginResponseDTO) {
        _setPreferenceData(value);
        isSuccess.value = true;
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;
    });
  }

  void _setPreferenceData(LoginResponseDTO responseDTO) {
    getStorage.write(PrefKey.keyIsLoggedIn, true);
    getStorage.write(PrefKey.keyAccessToken, responseDTO.accessToken);
    getStorage.write(PrefKey.keyRefreshToken, responseDTO.refreshToken);
    LoggedUserDTO? loggedUserDTO =
        LoggedUserDTO.fromJson(Jwt.parseJwt(responseDTO.accessToken ?? ''));
    loggedUserDTO.loggedUserProfile = responseDTO.loggedUserProfile;
    getStorage.write(PrefKey.keyLoggedUserDTO, loggedUserDTO.toJson());
    getStorage.write(PrefKey.keySelectedUserDTO, loggedUserDTO.toJson());
    if (responseDTO.loggedUserProfile != null) {
      getStorage.write(PrefKey.keySelectedUserProfileDTO,
          responseDTO.loggedUserProfile?.toJson());
    }
  }
}
