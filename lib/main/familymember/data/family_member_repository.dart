import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../prefkey/pref_key.dart';
import '../../../widget/dialog/cmed_dialog.dart';
import '../../auth/login/presentation/view/login_page.dart';
import '../addfamilymember/dto/family_member_otp_response.dart';
import '../domain/dto/get_family_member_response_dto.dart';
import 'i_family_member_base_repository.dart';
import 'i_family_member_remote_data_provider.dart';

class FamilyMemberRepository extends IFamilyMemberBaseRepository {
  final IFamilyMemberRemoteDataProvider provider;

  FamilyMemberRepository(this.provider);

  @override
  Future<List<FamilyMember>?> receiveData(String path) async {
    try {
      Response<dynamic>? response = await provider.receiveData(path);
      if (response == null) return null;
      if (response.statusCode == ApiConstant.RESPONSE_CODE_TOKEN_EXPIRE) {
        CMEDDialogs.showSingleButtonDialog('label_session_expire'.tr, cancelable: false, onButtonClick: () async {
          await logout();
        });

        return null;
      } else {
        return GetFamilyMemberResponseDTO.fromJson(response.body).content;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  // logout() async {
  //   var language = getStorage.read(PrefKey.keyIsEnglishLanguageSelected);
  //   getStorage.write(PrefKey.keyIsLoggedIn, false);
  //   getStorage.write(PrefKey.keyAccessToken, '');
  //   getStorage.write(PrefKey.keyRefreshToken, '');
  //   getStorage.remove(PrefKey.keyLoggedUserDTO);
  //   getStorage.remove(PrefKey.keySelectedUserProfileDTO);
  //   getStorage.remove(PrefKey.keySelectedUserDTO);
  //   getStorage.remove(PrefKey.keyFamilyMemberList);
  //   getStorage.remove(PrefKey.keyCompanyList);
  //   getStorage.remove(PrefKey.keyFacilityDTO);
  //   getStorage.remove(PrefKey.keySavedCompanyDTO);
  //   getStorage.remove(PrefKey.keyIsDoNotAskAgain);
  //   getStorage.remove(PrefKey.keyIsDarkTheme);
  //   await getStorage.erase().then((value) {
  //     getStorage.write(PrefKey.keyIsEnglishLanguageSelected, language);
  //     Future.delayed(Duration.zero, () async {
  //       Get.offAllNamed(LoginPage.PATH);
  //     });
  //   });
  // }
  logout() async {
    var language = getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true;
    FirebaseMessaging.instance.deleteToken();
    getStorage.write(PrefKey.keyIsLoggedIn, false);
    getStorage.write(PrefKey.keyAccessToken, '');
    getStorage.write(PrefKey.keyFamilyMemberList, null);
    getStorage.remove(PrefKey.keyFamilyMemberList);
    getStorage.write(PrefKey.keyRefreshToken, '');
    getStorage.write(PrefKey.keyLoggedUserDTO, null);
    getStorage.remove(PrefKey.keyLoggedUserDTO);
    getStorage.write(PrefKey.keySelectedUserProfileDTO, null);
    getStorage.remove(PrefKey.keySelectedUserProfileDTO);
    getStorage.write(PrefKey.keySelectedUserDTO, null);
    getStorage.remove(PrefKey.keySelectedUserDTO);
    getStorage.write(PrefKey.keyCompanyList, null);
    getStorage.remove(PrefKey.keyCompanyList);
    getStorage.remove(PrefKey.keyFacilityDTO);
    getStorage.write(PrefKey.keySavedCompanyDTO, null);
    getStorage.remove(PrefKey.keySavedCompanyDTO);
    getStorage.remove(PrefKey.keyIsDoNotAskAgain);
    getStorage.remove(PrefKey.keyIsDarkTheme);
    getStorage.remove(PrefKey.keyIsRememberCallType);
    getStorage.remove(PrefKey.keyIsCallTypeAudio);
    getStorage.remove(PrefKey.keyIsDarkTheme);
    await getStorage.erase().then((value) {
      getStorage.write(PrefKey.keyIsEnglishLanguageSelected, language);
      Future.delayed(Duration.zero, () async {
        Get.offAllNamed(LoginPage.PATH);
      });
    });
    // getStorage.write(PrefKey.keyLoggedUserDTO, null);
    // getStorage.write(PrefKey.keySelectedUserDTO, null);
  }

  @override
  Future<void> sendData(String path, dynamic data) async {
    return;
  }

  @override
  Future<dynamic> addFamilyMember(String param, dynamic data) async {
    try {
      Response<dynamic>? response = await provider.addFamilyMember(param, data);
      if (response == null) return null;
      if (response.statusCode == ApiConstant.RESPONSE_CODE_TOKEN_EXPIRE) {
        CMEDDialogs.showSingleButtonDialog('label_session_expire'.tr, cancelable: false, onButtonClick: () async {
          await logout();
        });

        return null;
      } else {
        if (response.status.hasError) {
          return response.statusCode;
        } else {
          return FamilyMember.fromJson(response.body);
        }
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<FamilyMember?> updateFamilyMember(String param, dynamic data) async {
    try {
      Response<FamilyMember?>? response = await provider.updateFamilyMember(param, data);
      if (response == null) return null;
      if (response.statusCode == ApiConstant.RESPONSE_CODE_TOKEN_EXPIRE) {
        CMEDDialogs.showSingleButtonDialog('label_session_expire'.tr, cancelable: false, onButtonClick: () async {
          await logout();
        });

        return null;
      } else {
        if (response.status.hasError) {
          return null;
        } else {
          return response.body;
        }
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<FamilyMemberOTPResponse?> getOTP(String param) async {
    try {
      Response<FamilyMemberOTPResponse?>? response = await provider.getOTP(param);
      if (response == null) return null;
      if (response.statusCode == ApiConstant.RESPONSE_CODE_TOKEN_EXPIRE) {
        CMEDDialogs.showSingleButtonDialog('label_session_expire'.tr, cancelable: false, onButtonClick: () async {
          await logout();
        });

        return null;
      } else {
        if (response.status.hasError) {
          return null;
        } else {
          return response.body;
        }
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<UserDTO?> getUser(String param) async {
    try {
      Response<UserDTO?>? response = await provider.getUser(param);
      if (response == null) return null;
      if (response.statusCode == ApiConstant.RESPONSE_CODE_TOKEN_EXPIRE) {
        CMEDDialogs.showSingleButtonDialog('label_session_expire'.tr, cancelable: false, onButtonClick: () async {
          await logout();
        });

        return null;
      }else {
        if (response.status.hasError) {
          return null;
        } else {
          return response.body;
        }
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }
}
