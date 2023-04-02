import 'dart:convert';

import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:cmed_user_app_flutter/enum/referral_enum.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/notification/data/i_notification_base_repository.dart';
import 'package:cmed_user_app_flutter/main/notification/domain/dto/unseen_notification_count_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/data/i_profile_repository.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/data/i_telemedicine_repository.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/company_dto.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:cmed_user_app_flutter/main/useractivity/domain/dto/user_activity.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:cmed_user_app_flutter/utils/url_utils.dart';
import 'package:cmed_user_app_flutter/widget/ads/data/i_ads_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../enum/blood_group_enum.dart';
import '../../../../utils/utils.dart';
import '../../../../widget/dialog/cmed_dialog.dart';
import '../../../familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';
import '../../../telemedicine/domain/dto/post_refer_request_dto.dart';
import '../../../telemedicine/domain/dto/refer_dto.dart';

class HomeController extends ManageFamilyMemberController {
  var doctorInfoList = [].obs;
  var notificationCount = 0.obs;
  final INotificationBaseRepository? notificationBaseRepository;

  var facilityDTO = FacilityDTO().obs;
  var companyList = <CompanyDTO>[].obs;
  var selectedCompanyDTO = CompanyDTO().obs;
  var savedCompanyDTO = CompanyDTO().obs;
  var companyDropdownList = <MasterDataDTO>[].obs;

  var isEligibleForTelemedicine = false.obs;
  var isAssignToMultipleCompany = false.obs;
  var isDoNotAskMeAgain = false.obs;
  var isLoadingAds = false.obs;
  var isEnglishLanguage = true.obs;
  var isDrawerLogoVisible = false.obs;

  final IAdsBaseRepository? adsRepository;
  final IBaseRepository repository;
  final ITelemedicineRepository? telemedicineRepository;
  final IProfileRepository? profileRepository;
  final IBaseRepository? userActivityRepository;

  HomeController(
      {required this.repository,
      this.adsRepository,
      this.telemedicineRepository,
      this.profileRepository,
      this.notificationBaseRepository,
      this.userActivityRepository,
      familyMemberRepository})
      : super(familyMemberRepository: familyMemberRepository);

  @override
  void onInit() {
    super.onInit();
    currentSelectedUser.value = selectedUserDTO.value;
    getAvailableDoctorList();
    getFacilities();
    getCompanies();
    getNotificationCount();
    isEnglishLanguage.value =
        getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true;
  }

  bool isDoNotAskMeAgainSelected() {
    if (getStorage.read(PrefKey.keyIsDoNotAskAgain) != null) {
      isDoNotAskMeAgain.value =
          getStorage.read(PrefKey.keyIsDoNotAskAgain) ?? false;
    }
    if (isDoNotAskMeAgain.value) {
      savedCompanyDTO.value =
          CompanyDTO.fromJson(getStorage.read(PrefKey.keySavedCompanyDTO));
    }
    return isDoNotAskMeAgain.value;
  }

  setSelectedUserDTO(LoggedUserDTO selectedUserDTO) {
    currentSelectedUser.value = selectedUserDTO;
    getStorage.write(PrefKey.keySelectedUserDTO, selectedUserDTO.toJson());
    getCompanies();
  }

  getAvailableDoctorList() {
    if (isLoadingAds.isTrue) return;
    isLoadingAds.value = true;
    adsRepository
        ?.receiveData(AllUrl.getAvailableDoctorListUrl())
        .then((value) {
      isLoadingAds.value = false;
      if (value != null) {
        doctorInfoList.value = value;
        debugPrint("value:$value");
      }
    });
  }

  void getNotificationCount() {
    notificationBaseRepository
        ?.receiveUnseenNotificationCount(AllUrl.getUnseenNotificationCount(
            currentSelectedUser.value.loggedUserProfile?.userId ?? -1))
        .then((value) {
      if (value is UnviewedNotificationDTO) {
        notificationCount.value = (value).unviewed ?? 0;
        debugPrint(notificationCount.value.toString());
      }
    });
  }

  getFacilities() {
    if (getStorage.read(PrefKey.keyFacilityDTO) != null) {
      facilityDTO.value =
          FacilityDTO.fromJson(getStorage.read(PrefKey.keyFacilityDTO));
    }
    telemedicineRepository
        ?.receiveData(AllUrl.getFacilitiesUrl(ReferralEnum.TELEMEDICINE.name,
            ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.SMALL_PAGE_SIZE))
        .then((value) => {
              if (value != null && value is List<FacilityDTO>)
                {
                  facilityDTO.value = value[0],
                  getStorage.remove(PrefKey.keyFacilityDTO),
                  getStorage.write(
                      PrefKey.keyFacilityDTO, facilityDTO.value.toJson()),
                },
            });
  }

  getCompanies() {
    if (getStorage.read(PrefKey.keyCompanyList) != null) {
      var cList = jsonDecode(getStorage.read(PrefKey.keyCompanyList));
      companyList.clear();
      companyList.value = List<CompanyDTO>.from(
          cList.map((model) => CompanyDTO.fromJson(model)));
      _selectCompanyToRefer(companyList);
    }
    telemedicineRepository
        ?.getCompanies(AllUrl.geCompaniesUrl(
            LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO))
                    .loggedUserProfile
                    ?.userId ??
                0))
        .then((value) => {
              if (value != null && value is List<CompanyDTO>)
                {
                  companyList.clear(),
                  companyList.value = value
                      .where((element) =>
                          ((element.isTelemedicineAllowed ?? false) &&
                              !(element.type
                                      ?.toString()
                                      .toUpperCase()
                                      .startsWith("SSK") ??
                                  false)))
                      .toList(),
                  getStorage.remove(PrefKey.keyCompanyList),
                  getStorage.write(
                      PrefKey.keyCompanyList,
                      jsonEncode(value
                          .where((element) =>
                              ((element.isTelemedicineAllowed ?? false) &&
                                  !(element.type
                                          ?.toString()
                                          .toUpperCase()
                                          .startsWith("SSK") ??
                                      false)))
                          .toList())),
                  _selectCompanyToRefer(companyList),
                },
            });
  }

  _selectCompanyToRefer(List<CompanyDTO> list) {
    isEligibleForTelemedicine.value = list.isNotEmpty;
    isAssignToMultipleCompany.value = list.length > 1;
    if (!isAssignToMultipleCompany.value) {
      selectedCompanyDTO.value = list.isNotEmpty ? list[0] : CompanyDTO();
    } else {
      companyDropdownList.clear();
      for (CompanyDTO c in list) {
        companyDropdownList.add(MasterDataDTO(
            value: c.companyUserId,
            labelEn: c.companyName,
            labelBn: c.companyName));
      }
    }
  }

  ReferDTO _getReferDTO(int companyUserId) {
    ReferDTO dto = ReferDTO();
    dto.createdById = companyUserId;
    dto.facilityId = facilityDTO.value.id;
    dto.userId = selectedUserDTO.value.id;
    dto.referTo = ReferralEnum.TELEMEDICINE.name;
    dto.disease = ReferralEnum.OTHER.name;
    dto.reason = ReferralEnum.OTHER.name;
    dto.referStatus = ReferralEnum.WAITING.name;
    dto.appName = "USER_APP";
    return dto;
  }

  bool isReferring = false;

  referToTelemedicine(int companyUserId) {
    if (isReferring) return;
    isReferring = true;
    telemedicineRepository
        ?.sendData(AllUrl.sendReferralUrl(),
            PostReferRequestDTO(_getReferDTO(companyUserId)).toJson())
        .then((value) => {
              isReferring = false,
              if (value != null)
                {
                  _makePhoneCall(facilityDTO.value.phone ?? "+8809677221222"),
                }
              else
                {
                  CMEDToastUtils.showErrorToast(
                      'error_massage_something_wrong'.tr),
                }
            });
  }

  void callCMED() {
    _makePhoneCall(UrlUtils.CMED_PHONE);
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launch(launchUri.toString());
  }

  String getBloodGroupFromValue() {
    if (currentSelectedUser.value.loggedUserProfile?.bloodGroup == null) {
      return "N/A";
    }
    for (BloodGroupEnum b in BloodGroupEnum.values) {
      if (b.value == currentSelectedUser.value.loggedUserProfile?.bloodGroup) {
        return getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true
            ? b.nameEn
            : b.nameBn;
      }
    }
    return "N/A";
  }

  Future<void> onRefresh() async {
    getNotificationCount();
    getProfile();
  }

  Future<void> getProfile() async {
    profileRepository
        ?.receiveData(AllUrl.getCustomProfileByUserIdUrl(
            selectedUserDTO.value.loggedUserProfile?.userId?.toInt()))
        .then(
      (value) {
        var userProfile = value as UserProfile;
        selectedUserDTO.value.loggedUserProfile = userProfile;
        currentSelectedUser.value.loggedUserProfile = userProfile;
        getStorage.write(
            PrefKey.keySelectedUserDTO, selectedUserDTO.value.toJson());
      },
    );
  }

  showExitDialog() async {
    CMEDDialogs.showDoubleButtonDialog(
      "label_dont_you_need_more_help".tr,
      onNegativeButtonClick: () => {
        SystemNavigator.pop(),
      },
    );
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

  sendUserActivity() {
    telemedicineRepository
        ?.getCompanies(AllUrl.geCompaniesUrl(
            LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO))
                    .loggedUserProfile
                    ?.userId ??
                0))
        .then((value) {
      userActivityRepository
          ?.sendData(
          AllUrl.sendUserActivityUrl(loggedUserDTO?.id),
          (UserActivity(
              appUserId: loggedUserDTO?.id,
              memberId: _getFamilyMemberId(),
              companyId: value
                          .where((element) => element.companyId != null)
                  .map((e) => e.companyId!)
                  .toList(),
              isUsedApp: false,
              platform: Utils.getPlatformName()))
              .toJson())
          .then((value) {
        debugPrint(value?.toJson().toString());
      });
    });
  }

  _getFamilyMemberId() {
    if (currentSelectedUser.value.id != loggedUserDTO?.id) {
      return currentSelectedUser.value.id;
    } else {
      return null;
    }
  }
}
