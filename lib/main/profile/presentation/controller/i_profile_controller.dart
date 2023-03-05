import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/data/i_profile_repository.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../enum/gender_enum.dart';
import '../../../auth/login/domain/dto/user_dto.dart';

abstract class IProfileController extends IBaseController {
  var userProfile = UserProfile().obs;

  List<MasterDataDTO> genderList = [];

  var gender = "".obs;
  var genderObject = MasterDataDTO().obs;

  var relation = MasterDataDTO().obs;
  var height = "".obs;

  var birthDate = 0.obs;

  final IProfileRepository? repository;

  IProfileController(this.repository) {
    super.onInit();
    initUserProfile(selectedUserDTO.value.loggedUserProfile);
  }

  initUserProfile(UserProfile? profile) async {
    await repository?.receiveData(AllUrl.getCustomProfileByUserIdUrl(profile?.userId?.toInt())).then((value) {
      if (value != null && value is UserProfile) {
        profile = value;
      }
    });
    genderList.clear();
    userProfile.value = profile ?? UserProfile();
    birthDate.value = userProfile.value.birthday??0;
    try{
      for (GenderEnum g in GenderEnum.values){

        if(g.value == userProfile.value.gender){
          genderList.add(MasterDataDTO(value: g.value,labelEn: g.genderFull, labelBn: g.genderFullBn, isSelected: true));
          gender.value = getStorage.read(PrefKey.keyIsEnglishLanguageSelected)??true ? g.genderFull??'' : g.genderFullBn??'';
          genderObject.value = MasterDataDTO(value: g.value,labelEn: g.genderFull, labelBn: g.genderFullBn);
        }else {
          genderList.add(MasterDataDTO(value: g.value,labelEn: g.genderFull, labelBn: g.genderFullBn, isSelected: false));
        }
      }
    }catch(e){
      debugPrint("e:$e");
    }

    if (userProfile.value.height == null || userProfile.value.height! < 1.0) {
      height.value = "N/A";
    }
    else {
      convertCentimeterToFeetInch();
    }
  }

  void convertCentimeterToFeetInch(){
    height.value = "${Utils.getFeetFromCentimeter(userProfile.value.height)} ft. ${Utils.getInchFromCentimeter(userProfile.value.height).toStringAsFixed(1)} in.".replaceAll(".0", "");
  }

  Future<void> getCustomProfile(UserProfile? up) async {
    await repository?.receiveData(AllUrl.getCustomProfileByUserIdUrl(up?.userId?.toInt())).then((value) {
      if (value != null && value is UserProfile) {
        _setUpdatedProfileToLocalStorage(value);
        print(value);
      }
    });
  }

  _setUpdatedProfileToLocalStorage(UserProfile up) {
    LoggedUserDTO loggedUserDTO = LoggedUserDTO();
    loggedUserDTO.username = selectedUserDTO.value.username;
    loggedUserDTO.id = up.userId;
    loggedUserDTO.phone = up.phone;
    loggedUserDTO.firstName = up.firstName;
    loggedUserDTO.lastName = up.lastName;
    loggedUserDTO.loggedUserProfile = up;
    getStorage.write(PrefKey.keySelectedUserDTO, loggedUserDTO.toJson());
    getStorage.write(PrefKey.keySelectedUserProfileDTO, up.toJson());
  }
}