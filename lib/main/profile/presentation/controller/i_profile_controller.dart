import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/data/i_profile_repository.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../enum/gender_enum.dart';

 abstract class IProfileController extends IBaseController{
  var userProfile = UserProfile().obs;
  var gender = "".obs ;
  final IProfileRepository? repository;
  IProfileController(this.repository){
   super.onInit();
   initUserProfile( selectedUserDTO?.loggedUserProfile);
  }

  initUserProfile(UserProfile? profile){
   userProfile.value = profile ?? UserProfile();
   GenderEnum genderEnum =  GenderEnum.values.where((element) => element.value == userProfile.value.gender).single;
   gender.value =   genderEnum.genderFull;
  }
}