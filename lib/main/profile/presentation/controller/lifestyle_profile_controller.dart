import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:flutter/material.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../api/all_url.dart';
import '../../../../enum/activity_level_enum.dart';
import '../../../../enum/food_preference_enum.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/date_utils.dart';
import '../../../../utils/toast_utils.dart';
import '../../../auth/login/domain/dto/user_dto.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';

class LifeStyleProfileController extends IProfileController {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  var smokingHabitsSelectedItemIndex = (-1).obs;
  TextEditingController smokingQuitDateController = TextEditingController();
  TextEditingController smokingQuitDateOthersController = TextEditingController();
  var smocking = "N/A".obs;

  var alcoholConsumptionSelectedItemIndex = (-1).obs;
  TextEditingController alcoholConsumptionDateController = TextEditingController();
  TextEditingController alcoholConsumptionDateOthersController = TextEditingController();
  var alcoholConsumption = "N/A".obs;

  List<MasterDataDTO> activityLevelList = [
    MasterDataDTO(labelEn: ActivityLevelEnum.VERY_HIGH.labelEn, value: ActivityLevelEnum.VERY_HIGH.value),
    MasterDataDTO(labelEn: ActivityLevelEnum.HIGH.labelEn, value: ActivityLevelEnum.HIGH.value),
    MasterDataDTO(labelEn: ActivityLevelEnum.NORMAL.labelEn, value: ActivityLevelEnum.NORMAL.value),
    MasterDataDTO(labelEn: ActivityLevelEnum.LOW.labelEn, value: ActivityLevelEnum.LOW.value),
  ];
  var selecteedActivityLevel = MasterDataDTO().obs;

  List<MasterDataDTO> foodPreferenceList = [
    MasterDataDTO(labelEn: FoodPreferenceEnum.VEGETARIAN.labelEn, value: FoodPreferenceEnum.VEGETARIAN.value),
    MasterDataDTO(labelEn: FoodPreferenceEnum.NON_VEGETARIAN.labelEn, value: FoodPreferenceEnum.NON_VEGETARIAN.value),
    MasterDataDTO(labelEn: FoodPreferenceEnum.VEGAN.labelEn, value: FoodPreferenceEnum.VEGAN.value),
  ];
  var selecteedFoodPreference = MasterDataDTO().obs;




  LifeStyleProfileController({repository}) : super(repository);

  @override
  void onInit() {
    super.onInit();
    initData();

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
    PatientPersonalHistory? patientPersonalHistory = userProfile.value.patientPersonalHistory;
    smokingHabitsSelectedItemIndex.value = patientPersonalHistory?.smoking == true ? 1 : patientPersonalHistory?.smoking == false ? 0 : -1;
    if(patientPersonalHistory?.smoking == true) {
      smokingQuitDateController = TextEditingController(text: CustomDateUtils.format(DateTime.now().subtract(Duration(days: patientPersonalHistory?.smokingDurationTime??0)).millisecondsSinceEpoch));
      smokingQuitDateOthersController = TextEditingController(text:  patientPersonalHistory?.smokingDescriptions);
      smocking.value = 'yes'.tr;
    } else {
      smokingQuitDateController = TextEditingController();
      smokingQuitDateOthersController = TextEditingController();
      smocking.value = 'no'.tr;
    }

    alcoholConsumptionSelectedItemIndex.value = patientPersonalHistory?.alcohol == true ? 1 : patientPersonalHistory?.alcohol == false ? 0 : -1;
    if(patientPersonalHistory?.alcohol == true) {
      alcoholConsumptionDateController = TextEditingController(text: CustomDateUtils.format(DateTime.now().subtract(Duration(days: patientPersonalHistory?.alcoholDurationTime??0)).millisecondsSinceEpoch));
      alcoholConsumptionDateOthersController = TextEditingController(text:  patientPersonalHistory?.alcoholDescriptions);
      alcoholConsumption.value = 'yes'.tr;
    } else {
      alcoholConsumptionDateController = TextEditingController();
      alcoholConsumptionDateOthersController = TextEditingController();
      alcoholConsumption.value = 'no'.tr;
    }


    selecteedActivityLevel.value = MasterDataDTO(labelEn: ActivityLevelEnum.getEnumByName(patientPersonalHistory?.activityLevel).labelEn, value: ActivityLevelEnum.getEnumByName(patientPersonalHistory?.activityLevel).value);
    selecteedFoodPreference.value = MasterDataDTO(labelEn: FoodPreferenceEnum.getEnumByName(patientPersonalHistory?.foodPreference).labelEn, value: FoodPreferenceEnum.getEnumByName(patientPersonalHistory?.foodPreference).value);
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
      userProfile.value.patientPersonalHistory?.smoking = smokingHabitsSelectedItemIndex.value == 1;
      userProfile.value.patientPersonalHistory?.smokingDurationUnit = "DAY";
      userProfile.value.patientPersonalHistory?.smokingDurationTime = DateTime.now().difference(DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(smokingQuitDateController.text)).inDays;
      userProfile.value.patientPersonalHistory?.smokingDescriptions = smokingHabitsSelectedItemIndex.value == 1 ? smokingQuitDateOthersController.text : null;

      updateCustomProfile();
    }
  }

  updateAlcoholConsumptionLifestyleProfile() {
    if(alcoholConsumptionInputValidator()) {
      userProfile.value.patientPersonalHistory?.alcohol = alcoholConsumptionSelectedItemIndex.value == 1;
      userProfile.value.patientPersonalHistory?.alcoholDurationUnit = "DAY";
      userProfile.value.patientPersonalHistory?.alcoholDurationTime = DateTime.now().difference(DateFormat(CustomDateUtils.DD_MMM_YYYY).parse(alcoholConsumptionDateController.text)).inDays;
      userProfile.value.patientPersonalHistory?.alcoholDescriptions = alcoholConsumptionSelectedItemIndex.value == 1 ? alcoholConsumptionDateOthersController.text : null;

      updateCustomProfile();
    }
  }

  updateActivityLevelProfile() {
      userProfile.value.patientPersonalHistory?.activityLevel = ActivityLevelEnum.getEnumByValue(selecteedActivityLevel.value.value).name;
      updateCustomProfile(canBack: false);
  }

  updateFoodPreferenceProfile() {
    userProfile.value.patientPersonalHistory?.foodPreference = FoodPreferenceEnum.getEnumByValue(selecteedFoodPreference.value.value).name;
    updateCustomProfile(canBack: false);
  }

  updateCustomProfile({bool canBack = true}) async {
    isLoading.value = true;
    repository?.updateProfile(AllUrl.getCustomProfileByUserIdUrl(userProfile.value.userId), userProfile.value).then((value) => {
      isLoading.value = false,
      if (value != null && value is UserProfile) {
        userProfile.value = value,
        _setUpdatedProfileToLocalStorage(value),
        {CMEDToastUtils.showSuccessToast('message_profile_update_successful'.tr)},
        if(canBack) Get.back(),
      }
      else {
        CMEDToastUtils.showErrorToast('message_profile_update_fail'.tr),
      }
    });
    initData();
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