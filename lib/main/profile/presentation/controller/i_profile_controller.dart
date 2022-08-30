import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/data/i_profile_repository.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../enum/gender_enum.dart';

abstract class IProfileController extends IBaseController {
  var userProfile = UserProfile().obs;
  List<MasterDataDTO> genderList = [];
  var gender = "".obs;
  var genderObject = MasterDataDTO().obs;

  var relation = "".obs;

  var height = "".obs;

  final IProfileRepository? repository;

  IProfileController(this.repository) {
    super.onInit();
    initUserProfile(selectedUserDTO?.loggedUserProfile);
  }

  initUserProfile(UserProfile? profile) {
    userProfile.value = profile ?? UserProfile();
    try{
      for (GenderEnum g in GenderEnum.values){
        genderList.add(MasterDataDTO(value: g.value,labelEn: g.genderFull));
        if(g.value == userProfile.value.gender){
          gender.value = g.genderFull;
          genderObject.value = MasterDataDTO(value: g.value,labelEn: g.genderFull);
        }
      }
    }catch(e){
      debugPrint("e:$e");
    }

    if (userProfile.value.height == null || userProfile.value.height! < 1.0) {
      height.value = "N/A";
    }
    else {
      height.value = "${Utils.getFeetFromCentimeter(userProfile.value.height)} ft. ${Utils.getInchFromCentimeter(userProfile.value.height).toStringAsFixed(2)} in.";
    }
  }
}