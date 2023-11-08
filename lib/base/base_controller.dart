import 'package:age_calculator/age_calculator.dart';
import 'package:cmed_user_app_flutter/basepaginationcontroller/base_pagination_controller.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../main/auth/login/domain/dto/user_dto.dart';
import '../main/auth/login/domain/dto/user_profile_dto.dart';
import '../main/masterdata/domain/dto/master_data_dto.dart';
import '../prefkey/pref_key.dart';

abstract class IBaseController extends GetxController {
  GetStorage getStorage = GetStorage();
  LoggedUserDTO? loggedUserDTO;
  var selectedUserDTO = LoggedUserDTO().obs;
  var currentSelectedUser = LoggedUserDTO().obs;
  var ageInYear = 0.obs;
  var ageInMonth = 0.obs;
  var isGenderFemale = false.obs;
  var isGenderMale = false.obs;

  var isLoading = false.obs;
  var isSuccess = false.obs;
  var isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (getStorage.read(PrefKey.keyLoggedUserDTO) != null) {
      loggedUserDTO = LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO));
    }
    initSelectedUserDTO();
  }

  initSelectedUserDTO(){
    if (getStorage.read(PrefKey.keySelectedUserDTO) != null) {
      selectedUserDTO.value = LoggedUserDTO.fromJson(getStorage.read(PrefKey.keySelectedUserDTO));
      getStorage.listenKey(PrefKey.keySelectedUserDTO, (value) {
        if(value != null) {
          selectedUserDTO.value = LoggedUserDTO.fromJson(value);
          currentSelectedUser.value = LoggedUserDTO.fromJson(value);
        }
      });
      if(selectedUserDTO.value.loggedUserProfile?.birthday != null) {
        var ageCalculator = AgeCalculator.age(DateTime.fromMillisecondsSinceEpoch(selectedUserDTO.value.loggedUserProfile!.birthday!));
        ageInYear.value = ageCalculator.years;
        ageInMonth.value = ageCalculator.years*12 + ageCalculator.months;
      }
      isGenderMale.value = selectedUserDTO.value.loggedUserProfile!.gender == 1;
      isGenderFemale.value = selectedUserDTO.value.loggedUserProfile!.gender == 2;
    } else {
      selectedUserDTO.value = loggedUserDTO??LoggedUserDTO();
    }
  }

  updateSelectedUserInLocal(FamilyMember fm){
    LoggedUserDTO updatedLoggedUser =LoggedUserDTO();
    updatedLoggedUser = selectedUserDTO.value;

    updatedLoggedUser.phone = fm.phone;
    updatedLoggedUser.userName = fm.username;
    updatedLoggedUser.id = fm.userId;
    updatedLoggedUser.firstName = fm.firstNameEn;
    updatedLoggedUser.lastName =  fm.lastNameEn;

    UserProfile profile = UserProfile();
    profile = selectedUserDTO.value.loggedUserProfile?? UserProfile();
    profile.photo = fm.photo;
    profile.birthday = fm.birthday;
    profile.bloodGroup = fm.bloodGroup;
    profile.bloodGroupDTO = fm.bloodGroupObj;
    profile.userId = fm.userId;
    profile.firstName = fm.firstNameEn;
    profile.lastName = fm.lastNameEn;
    profile.firstNameBn = fm.firstNameBn;
    profile.lastNameBn = fm.lastNameBn;
    profile.email = fm.email;
    profile.primaryOccupation = fm.primaryOccupation;
    profile.secondaryOccupation = fm.secondaryOccupation;
    profile.gender = fm.gender;
    profile.genderDTO = fm.genderObj;
    updatedLoggedUser.loggedUserProfile = profile;
    getStorage.remove(PrefKey.keySelectedUserDTO);
    getStorage.write(PrefKey.keySelectedUserDTO, updatedLoggedUser.toJson());
  }
}
