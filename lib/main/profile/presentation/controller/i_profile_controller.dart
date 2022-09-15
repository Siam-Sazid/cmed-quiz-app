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

  var relation = MasterDataDTO().obs;
  var height = "".obs;

  var birthDate = 0.obs;

  final IProfileRepository? repository;

  IProfileController(this.repository) {
    super.onInit();
    initUserProfile(selectedUserDTO.value.loggedUserProfile);
  }

  initUserProfile(UserProfile? profile) {
    genderList.clear();
    userProfile.value = profile ?? UserProfile();
    birthDate.value = userProfile.value.birthday??0;
    try{
      for (GenderEnum g in GenderEnum.values){

        if(g.value == userProfile.value.gender){
          genderList.add(MasterDataDTO(value: g.value,labelEn: g.genderFull,isSelected: true));
          gender.value = g.genderFull;
          genderObject.value = MasterDataDTO(value: g.value,labelEn: g.genderFull);
        }else {
          genderList.add(MasterDataDTO(value: g.value,labelEn: g.genderFull,isSelected: false));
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
}