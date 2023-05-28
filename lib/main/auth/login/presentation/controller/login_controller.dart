import 'dart:convert';

import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/base/base_controller.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/enum/gender_enum.dart';
import 'package:cmed_user_app_flutter/main/auth/login/data/login_repository.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/login_response_dto.dart';
import 'package:cmed_user_app_flutter/main/masterdata/data/master_data_repository.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/notification/firebase/FirebaseTokenHelper.dart';
import 'package:cmed_user_app_flutter/main/settings/presentation/view/delete_account.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/data/i_telemedicine_repository.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jwt_decode/jwt_decode.dart';

import '../../../../../prefkey/pref_key.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../../../utils/utils.dart';
import '../../../../masterdata/utils/master_data_constant.dart';
import '../../../../telemedicine/domain/dto/company_dto.dart';
import '../../../../useractivity/domain/dto/user_activity.dart';
import '../../../signup/enum/user_role_enum.dart';
import '../../domain/dto/user_dto.dart';

class LoginController extends IBaseController {
  final LoginRepository loginRepository;
  final MasterDataRepository? masterDataRepository;
  final ITelemedicineRepository? telemedicineRepository;
  final IBaseRepository? userActivityRepository;

  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  late TextEditingController nameController;

  late TextEditingController passwordController;
  var userId = '';
  var password = '';
  var isPasswordHidden = true.obs;
  var isEnglishLanguage = true.obs;

  var isTermConditionAccepted = true.obs;

  LoginController(
      {required this.loginRepository,
      this.masterDataRepository,
      this.telemedicineRepository,
      this.userActivityRepository});

  @override
  void onInit() {
    super.onInit();
    nameController =
        TextEditingController(text: kReleaseMode ? '' : '01914154717');
    passwordController =
        TextEditingController(text: kReleaseMode ? '' : '01914154717');
  }

  bool getDeleteStatus() {
    return Get.arguments?[0][DeleteAccount.DELETE_ACCOUNT_INFO] ?? false;
  }

  String? validatePhoneNumber(String value) {
    if (!GetUtils.isPhoneNumber(value)) {
      return 'error_message_invalid_phone'.tr;
    }
    return null;
  }

  String? validatePassword(String value) {
    if (value.length < 6) {
      return 'error_message_invalid_password'.tr;
    }
    return null;
  }

  doLogin() {
    if (isLoading.isTrue) return;
    final isValid = loginFormKey.currentState!.validate();
    if (!isValid) return;
    loginFormKey.currentState!.save();

    isLoading.value = true;

    loginRepository
        .receiveData(AllUrl.getLoginUrl(
            //nameController.text.trim(), passwordController.text.trim()))
            //'01810000141', '123456')) //ssk agent
            //'ssk_agent15', '123456')) // ssk agent
            //'01274837370', '01274837370')) // ssk member
            //'cmedguestagent1', '123456')) dhc agent
            //'01879819914', '01879819914')) dhc with telemedicine(having company)
            '01914154717', '01914154717')) //arman vai.
            //'01914154717', '01914154717')) //arman vai.
            //'01200008857', '123456')) //sskagent15
        .then((value) {
      if (value != null) {
        LoggedUserDTO? loggedUserDTO =
            LoggedUserDTO.fromJson(Jwt.parseJwt(value.accessToken ?? ''));
        if (loggedUserDTO.authorities != null &&
            loggedUserDTO.authorities!
                .contains(UserRoleEnum.ACCESS_USER_RESOURCES.name)) {
          _getMasterData(value);
        } else {
          isSuccess.value = false;
          isLoading.value = false;
          CMEDToastUtils.showErrorToast('message_no_access_to_app'.tr);
        }
      } else {
        isSuccess.value = false;
        isLoading.value = false;
      }
    }).catchError((errorMessage) {
      isSuccess.value = false;
      isLoading.value = false;
      CMEDToastUtils.showErrorToast(errorMessage);
    });
  }

  void _getMasterData(LoginResponseDTO responseDTO) {
    masterDataRepository?.receiveData(AllUrl.getMasterDataUrl()).then((value) {
      if (value != null) {
        if (value.isNotEmpty) {
          List<MasterDataDTO>? bloodGroupList = value
              .where((element) =>
                  element.type == MasterDataTypeConstant.TYPE_BLOOD_GROUP)
              .toList();
          getStorage.write(MasterDataTypeConstant.TYPE_BLOOD_GROUP_KEY,
              jsonEncode(bloodGroupList));
          try {
            responseDTO.loggedUserProfile?.bloodGroupDTO = bloodGroupList
                .where((element) =>
                    element.value == responseDTO.loggedUserProfile?.bloodGroup)
                .single;
            GenderEnum genderEnum = GenderEnum.values
                .where((element) =>
                    element.value == responseDTO.loggedUserProfile?.gender)
                .single;
            responseDTO.loggedUserProfile?.genderDTO = MasterDataDTO(
                labelEn: genderEnum.genderFull,
                value: genderEnum.value,
                labelBn: genderEnum.genderFullBn);
          } catch (e) {
            debugPrint("$e");
          }
          List<MasterDataDTO>? relationList = value
              .where((element) =>
                  element.type == MasterDataTypeConstant.TYPE_RELATION)
              .toList();
          getStorage.write(MasterDataTypeConstant.TYPE_RELATION_KEY,
              jsonEncode(relationList));

          List<MasterDataDTO>? occupationList = value
              .where((element) =>
                  element.type == MasterDataTypeConstant.TYPE_OCCUPATION)
              .toList();
          getStorage.write(MasterDataTypeConstant.TYPE_OCCUPATION_KEY,
              jsonEncode(occupationList));
        }
        _setPreferenceData(responseDTO);
      } else {
        isSuccess.value = false;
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
    _setFirebaseToken();
    sendUserActivity(responseDTO.loggedUserProfile?.userId);
    Future.delayed(const Duration(milliseconds: 500), () async {
      isSuccess.value = true;
    });
  }

  @override
  void onClose() {
    super.onClose();
    nameController.dispose();
    passwordController.dispose();
    isSuccess.value = false;
  }

  void _setFirebaseToken() {
    var tokenHelper = FirebaseTokenHelper();
    if (GetStorage().read(PrefKey.keyFCMToken) != null) {
      tokenHelper.firebaseTokenRegister(GetStorage().read(PrefKey.keyFCMToken));
    } else {
      FirebaseMessaging.instance
          .getToken()
          .then((value) => tokenHelper.firebaseTokenRegister(value));
    }
  }

  switchLanguage() {
    getStorage.write(PrefKey.keyIsEnglishLanguageSelected,
        !(getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true));
    Get.updateLocale(
        (getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true)
            ? const Locale('en', 'US')
            : const Locale('bn', 'BD'));
    isEnglishLanguage.value =
        getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true;
  }

  sendUserActivity(userId) {
    telemedicineRepository
        ?.getCompanies(AllUrl.geCompaniesUrl(
            LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO))
                    .loggedUserProfile
                    ?.userId ??
                0))
        .then((value) => {
              if (value != null && value is List<CompanyDTO>)
                {
                  userActivityRepository
                      ?.sendData(
                          AllUrl.sendUserActivityUrl(userId),
                          (UserActivity(
                                  appUserId: userId,
                                  companyId: value
                                      .where((element) =>
                                          element.companyId != null)
                                      .map((e) => e.companyId!)
                                      .toList(),
                                  isUsedApp: false,
                                  platform: Utils.getPlatformName()))
                              .toJson())
                      .then((value) {
                    debugPrint(value?.toJson().toString());
                  })
                },
            });
  }
}
