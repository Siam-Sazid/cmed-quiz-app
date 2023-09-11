import 'dart:convert';

import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/personal_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../api/all_url.dart';
import '../../../../enum/activity_level_enum.dart';
import '../../../../enum/food_preference_enum.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/date_utils.dart';
import '../../../../utils/toast_utils.dart';
import '../../../../utils/utils.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../telemedicine/data/telemedicine_repository.dart';
import '../../../useractivity/domain/data/user_activity_repository.dart';
import '../../../useractivity/domain/dto/user_activity.dart';

class LifeStyleProfileController extends IProfileController {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  int? loggedUuserId;
  var userProfile = UserProfile().obs;
  var userProfileCopy = UserProfile();

  var patientPersonalHistory;

  var smokingHabitsSelectedItemIndex = (-1).obs;
  TextEditingController smokingQuitDateController = TextEditingController();
  TextEditingController smokingQuitDateOthersController = TextEditingController();
  var smocking = "N/A".obs;

  var alcoholConsumptionSelectedItemIndex = (-1).obs;
  TextEditingController alcoholConsumptionDateController = TextEditingController();
  TextEditingController alcoholConsumptionDateOthersController = TextEditingController();
  var alcoholConsumption = "N/A".obs;

  List<MasterDataDTO> activityLevelList = [
    MasterDataDTO(labelEn: ActivityLevelEnum.VERY_HIGH.labelEn, labelBn: ActivityLevelEnum.VERY_HIGH.labelBn, value: ActivityLevelEnum.VERY_HIGH.value),
    MasterDataDTO(labelEn: ActivityLevelEnum.HIGH.labelEn,labelBn: ActivityLevelEnum.HIGH.labelBn, value: ActivityLevelEnum.HIGH.value),
    MasterDataDTO(labelEn: ActivityLevelEnum.NORMAL.labelEn,labelBn: ActivityLevelEnum.NORMAL.labelBn, value: ActivityLevelEnum.NORMAL.value),
    MasterDataDTO(labelEn: ActivityLevelEnum.LOW.labelEn,labelBn: ActivityLevelEnum.LOW.labelBn, value: ActivityLevelEnum.LOW.value),
  ];
  var selecteedActivityLevel = MasterDataDTO().obs;

  List<MasterDataDTO> foodPreferenceList = [
    MasterDataDTO(labelEn: FoodPreferenceEnum.VEGETARIAN.labelEn,labelBn: FoodPreferenceEnum.VEGETARIAN.labelBn, value: FoodPreferenceEnum.VEGETARIAN.value),
    MasterDataDTO(labelEn: FoodPreferenceEnum.NON_VEGETARIAN.labelEn,labelBn: FoodPreferenceEnum.NON_VEGETARIAN.labelBn, value: FoodPreferenceEnum.NON_VEGETARIAN.value),
    MasterDataDTO(labelEn: FoodPreferenceEnum.VEGAN.labelEn,labelBn: FoodPreferenceEnum.VEGAN.labelBn, value: FoodPreferenceEnum.VEGAN.value),
  ];
  var selecteedFoodPreference = MasterDataDTO().obs;

  LifeStyleProfileController({repository}) : super(repository);

  @override
  void onInit() {
    super.onInit();
    loggedUuserId = selectedUserDTO.value.loggedUserProfile?.userId;
    getCustomProfileDataFromRemote();
  }

  void getCustomProfileDataFromRemote() {
    isLoading.value = true;
    repository?.receiveData(AllUrl.getCustomProfileByUserIdUrl(loggedUuserId)).then((value) {
      if(value != null){
        _setUpdatedProfileToLocalStorage(value);
        userProfile.value = value;
        initData();
        isLoading.value = false;
      } else {
        isLoading.value = true;
        CMEDToastUtils.showErrorToast('message_no_internet'.tr);
      }
    });
  }

  void getCustomProfileDataFromLocal() {
    if(!isLoading.value) {
      userProfile.value = UserProfile.fromJson(getStorage.read(PrefKey.keySelectedUserProfileDTO));
      initData();
    }
  }

  @override
  void onClose() {
    super.onClose();
    smokingQuitDateController.dispose();
    smokingQuitDateOthersController.dispose();

    alcoholConsumptionDateController.dispose();
    alcoholConsumptionDateOthersController.dispose();
  }

  initData() {
    userProfileCopy = userProfile.value;
    //smoking
    patientPersonalHistory = userProfileCopy.patientPersonalHistory;
    if(patientPersonalHistory != null) {
      smokingHabitsSelectedItemIndex.value = patientPersonalHistory.smoking == true ? 1 : patientPersonalHistory.smoking == false ? 0 : -1;
      if(patientPersonalHistory.smoking == true) {
        smokingQuitDateController = TextEditingController(text: CustomDateUtils.getFormattedDateSubtractedFromTimeByUnit(unit: patientPersonalHistory.smokingDurationUnit, time: patientPersonalHistory.smokingDurationTime??0));
        smokingQuitDateOthersController = TextEditingController(text:  patientPersonalHistory.smokingDescriptions);
        smocking.value = 'yes'.tr;
      } else {
        smokingQuitDateController = TextEditingController();
        smokingQuitDateOthersController = TextEditingController();
        smocking.value = 'no'.tr;
        if(patientPersonalHistory.smoking == null) {
          smocking.value = 'N/A';
        }
      }

      alcoholConsumptionSelectedItemIndex.value = patientPersonalHistory.alcohol == true ? 1 : patientPersonalHistory.alcohol == false ? 0 : -1;
      if(patientPersonalHistory.alcohol == true) {
        alcoholConsumptionDateController = TextEditingController(text: CustomDateUtils.getFormattedDateSubtractedFromTimeByUnit(unit: patientPersonalHistory.alcoholDurationUnit, time: patientPersonalHistory.alcoholDurationTime??0));
        alcoholConsumptionDateOthersController = TextEditingController(text:  patientPersonalHistory.alcoholDescriptions);
        alcoholConsumption.value = 'yes'.tr;
      } else {
        alcoholConsumptionDateController = TextEditingController();
        alcoholConsumptionDateOthersController = TextEditingController();
        alcoholConsumption.value = 'no'.tr;
        if(patientPersonalHistory.alcohol == null) {
          alcoholConsumption.value = 'N/A';
        }
      }

      selecteedActivityLevel.value = MasterDataDTO(labelEn: ActivityLevelEnum.getEnumByName(patientPersonalHistory.activityLevel).labelEn, labelBn: ActivityLevelEnum.getEnumByName(patientPersonalHistory.activityLevel).labelBn, value: ActivityLevelEnum.getEnumByName(patientPersonalHistory.activityLevel).value);
      selecteedFoodPreference.value = MasterDataDTO(labelEn: FoodPreferenceEnum.getEnumByName(patientPersonalHistory.foodPreference).labelEn,labelBn: FoodPreferenceEnum.getEnumByName(patientPersonalHistory.foodPreference).labelBn, value: FoodPreferenceEnum.getEnumByName(patientPersonalHistory.foodPreference).value);
    } else {
      patientPersonalHistory = PatientPersonalHistory();
    }
  }

  bool smokingInputValidator() {
    if (smokingHabitsSelectedItemIndex.value == 1 && (smokingQuitDateController.text.isEmpty || smokingQuitDateController.text == 'N/A')) {
      CMEDToastUtils.showErrorToast('Select date');
      return false;
    }
    return true;
  }

  bool alcoholConsumptionInputValidator() {
    if (alcoholConsumptionSelectedItemIndex.value == 1 && (alcoholConsumptionDateController.text.isEmpty || alcoholConsumptionDateController.text == 'N/A')) {
      CMEDToastUtils.showErrorToast('Select date');
      return false;
    }
    return true;
  }

  updateSmokingLifestyleProfile() {
    if(smokingInputValidator()) {
      patientPersonalHistory.smoking = smokingHabitsSelectedItemIndex.value == 1;
      patientPersonalHistory.smokingDurationUnit = "DAY";
      patientPersonalHistory.smokingDurationTime = smokingHabitsSelectedItemIndex.value == 1 ? DateTime.now().difference(DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(smokingQuitDateController.text)).inDays: null;
      patientPersonalHistory.smokingDescriptions = smokingHabitsSelectedItemIndex.value == 1 ? smokingQuitDateOthersController.text : null;

      userProfileCopy.patientPersonalHistory = patientPersonalHistory;
      updateCustomProfile();
    }
  }

  updateAlcoholConsumptionLifestyleProfile() {
    if(alcoholConsumptionInputValidator()) {
      patientPersonalHistory.alcohol = alcoholConsumptionSelectedItemIndex.value == 1;
      patientPersonalHistory.alcoholDurationUnit = "DAY";
      patientPersonalHistory.alcoholDurationTime = alcoholConsumptionSelectedItemIndex.value == 1 ? DateTime.now().difference(DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(alcoholConsumptionDateController.text)).inDays: null;
      patientPersonalHistory.alcoholDescriptions = alcoholConsumptionSelectedItemIndex.value == 1 ? alcoholConsumptionDateOthersController.text : null;

      userProfileCopy.patientPersonalHistory = patientPersonalHistory;
      updateCustomProfile();
    }
  }

  updateActivityLevelProfile() {
      patientPersonalHistory.activityLevel = ActivityLevelEnum.getEnumByValue(selecteedActivityLevel.value.value).name;
      userProfileCopy.patientPersonalHistory = patientPersonalHistory;
      updateCustomProfile(canBack: false);
  }

  updateFoodPreferenceProfile() {
    patientPersonalHistory.foodPreference = FoodPreferenceEnum.getEnumByValue(selecteedFoodPreference.value.value).name;
    userProfileCopy.patientPersonalHistory = patientPersonalHistory;
    updateCustomProfile(canBack: false);
  }

  updateCustomProfile({bool canBack = true}) async {
    isLoading.value = true;
    sendUserActivity();
    userProfileCopy.email =  userProfileCopy.email?.trim() == "" ? null : userProfileCopy.email; //error if empty
    repository?.updateProfile(AllUrl.getCustomProfileByUserIdUrl(userProfileCopy.userId), userProfileCopy).then((value) => {
      isLoading.value = false,
      if (value != null && value is UserProfile) {
        userProfileCopy = value,
        userProfile.value = value,
        _setUpdatedProfileToLocalStorage(value),
        {CMEDToastUtils.showSuccessToast('message_profile_update_successful'.tr)},
        if(canBack) Get.back(),
      }
      else {
        //CMEDToastUtils.showErrorToast('message_profile_update_fail'.tr),
      }
    });
    initData();
    Get.find<PersonalProfileController>().initData();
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

  sendUserActivity() {
    Get.find<TelemedicineRepository>().getCompanies(AllUrl.geCompaniesUrl(loggedUserDTO?.id)).then((value)=>{
      if (value != null) {
        Get.find<UserActivityRepository>().sendData(
            AllUrl.sendUserActivityUrl(loggedUserDTO?.id),
            UserActivity(
                appUserId: loggedUserDTO?.id,
                memberId: currentSelectedUser.value.id != loggedUserDTO?.id ? currentSelectedUser.value.id : null,
                companyId: value.where((element) => element.companyId != null).map((e) => e.companyId!).toList(),
                isUsedApp: true,
                platform: Utils.getPlatformName()
            ).toJson()
        ),
      }
    });
  }
}