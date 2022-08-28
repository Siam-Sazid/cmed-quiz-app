import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/data/i_profile_repository.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../enum/gender_enum.dart';

abstract class IProfileController extends IBaseController {
  var userProfile = UserProfile().obs;
  var gender = "".obs;

  var relation = "".obs;

  var height = "".obs;

  final IProfileRepository? repository;

  IProfileController(this.repository) {
    super.onInit();
    initUserProfile(selectedUserDTO?.loggedUserProfile);
  }

  initUserProfile(UserProfile? profile) {
    userProfile.value = profile ?? UserProfile();
    GenderEnum genderEnum = GenderEnum.values
        .where((element) => element.value == userProfile.value.gender)
        .single;
    gender.value = genderEnum.genderFull;
    if (userProfile.value.height == null || userProfile.value.height! < 1.0) {
      height.value = "N/A";
    }
    else {
      height.value = "${Utils.getFeetFromCentimeter(userProfile.value.height)} ft. ${Utils.getInchFromCentimeter(userProfile.value.height).toStringAsFixed(2)} in.";
    }
  }
}