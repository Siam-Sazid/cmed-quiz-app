import 'dart:convert';
import 'dart:io';
import 'dart:math';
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
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../enum/blood_group_enum.dart';
import '../../../../enum/status_code_enum.dart';
import '../../../../utils/utils.dart';
import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../widget/dialog/cmed_dialog.dart';
import '../../../../widget/dialog/cmed_input_dialog.dart';
import '../../../familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';
import '../../../telemedicine/domain/dto/AgentDetailsDto.dart';
import '../../../telemedicine/domain/dto/bkash_make_payment_response_dto.dart';
import '../../../telemedicine/domain/dto/bkash_payment_complete_response_dto.dart';
import '../../../telemedicine/domain/dto/cancel_agreement_dto.dart';
import '../../../telemedicine/domain/dto/post_refer_request_dto.dart';
import '../../../telemedicine/domain/dto/refer_dto.dart';
import '../../../telemedicine/presentation/view/bkash_agreement_dialog.dart';
import '../../../telemedicine/presentation/view/bkash_make_payment_webview_dialog.dart';
import 'package:cmed_jitsi/jitsi_meet.dart';

class HomeController extends ManageFamilyMemberController {
  var doctorInfoList = [].obs;
  var notificationCount = 0.obs;
  final INotificationBaseRepository? notificationBaseRepository;

  var facilityDTO = FacilityDTO().obs;
  var companyList = <CompanyDTO>[].obs;
  var selectedCompanyDTO = CompanyDTO().obs;
  var savedCompanyDTO = CompanyDTO().obs;
  var agentDetailsDto = AgentDetailsDto().obs;
  var companyDropdownList = <MasterDataDTO>[].obs;
  
  var isAssignToMultipleCompany = false.obs;
  var isDoNotAskMeAgain = false.obs;
  var isLoadingAds = false.obs;
  var isEnglishLanguage = true.obs;
  var isDrawerLogoVisible = false.obs;

  var isCompanyListEmpty = false.obs;
  var isPaymentProcessing = false.obs;
  var isEditBkashAgreement = false.obs;
  var telemedicineFeatureType = "";
  bool isReferring = true;
  int selectedReferralUserId = 0;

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
              if (value != null && value is List<CompanyDTO>){
                  companyList.clear(),
                  companyList.value = value.where(
                    (element) =>
                    (element.isTelemedicineAllowed ?? false)
                  ).toList(),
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
    isCompanyListEmpty.value = list.isEmpty;
    isAssignToMultipleCompany.value = list.length > 1;
    if (!isAssignToMultipleCompany.value) {
      selectedCompanyDTO.value = list.isNotEmpty ? list[0] : CompanyDTO();
    } else {
      companyDropdownList.clear();
      for (CompanyDTO c in list) {
        companyDropdownList.add(MasterDataDTO(
            value: c.companyUserId,
            labelEn: c.companyName,
            labelBn: c.companyName,
            extra: c.type));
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

  //1.
  callDoctor() async {
    getFacilities();
    getCompanies();
    if(!isPaymentProcessing.value) {
      showRequestCallDialog();
    }
  }
  //2.
  showRequestCallDialog() async {
    CMEDDialogs.showDoubleButtonDialog('label_dialog_call_doctor'.tr,
        centerImageUrl: 'assets/images/img_customer_service.svg',
        onPositiveButtonClick: () {
          if(isCompanyListEmpty.value) {
            telemedicineFeatureType = "USER_REFERRAL";
            selectedReferralUserId = currentSelectedUser.value.id ?? 0;
            getPaymentAggrementAndRequestCall();
          } else {
            if (isDoNotAskMeAgainSelected()) {
              referToTelemedicineByCompanyUser(savedCompanyDTO.value);
            } else {
              selectCompanyToReferToTelemedicine();
            }
          }
        }
    );
  }

  //2.1
  getPaymentAggrementAndRequestCall() {
    isEditBkashAgreement.value = false;
    isPaymentProcessing.value = true;
    telemedicineRepository?.getPaymentAgreementDetails(AllUrl.getPaymentAgreementDetailsUrl()).then((value) => {
      isPaymentProcessing.value = false,
      print('getPaymentAgreementDetails'),
      print(jsonEncode(value)),
      agentDetailsDto.value = value??AgentDetailsDto(),
      if (value != null && value is AgentDetailsDto) {
        if(value.agreementId == null || value.agreementId == "") {
          setBkashPaymentAgreement(),
        } else {
          CMEDInputDialogs.showPaymentMethodDailog(),
        }
      } else {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
      }
    });
  }
  //2.2
  selectCompanyToReferToTelemedicine() {
    if (isAssignToMultipleCompany.value) {
      CMEDBottomSheetNavigator.openCompanySelectionBottomSheet(
              (data) {
            MasterDataDTO selectedItem = data;
            selectedCompanyDTO.value = CompanyDTO(
                companyUserId: selectedItem.value,
                companyName: selectedItem.labelEn,
                type: selectedItem.extra,
                isTelemedicineAllowed: true
            );
            referToTelemedicineByCompanyUser(selectedCompanyDTO.value);
          },
          companyDropdownList
      );
    } else {
      referToTelemedicineByCompanyUser(selectedCompanyDTO.value);
    }
  }
  //2.3
  referToTelemedicineByCompanyUser(CompanyDTO selectedCompany) {
    var companyUserId = selectedCompany.companyUserId ?? 0;
    if(selectedCompany.type?.toString().toUpperCase().startsWith("SSK") ?? false) {
      telemedicineFeatureType = "SSK_REFERRAL";
      selectedReferralUserId = companyUserId;
      getPaymentAggrementAndRequestCall();
    } else {
      telemedicineFeatureType = "DHC_REFERRAL";
      referToTelemedicineByUserId(companyUserId);
    }
  }
  //2.4
  referToTelemedicineByUserId(int companyUserId) {
    CMEDToastUtils.showSuccessToast('message_telemedicine_refer_successful'.tr);
    joiningMeeting();
    if (isReferring) return;
    isReferring = true;
    telemedicineRepository?.sendData(AllUrl.sendReferralUrl(), PostReferRequestDTO(_getReferDTO(companyUserId)).toJson()).then((value) => {
      isReferring = false,
      if (value != null){
        CMEDToastUtils.showSuccessToast('message_telemedicine_refer_successful'.tr),
        //makePhoneCall(facilityDTO.value.phone ?? "+8809677221222"),
      }
      else {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
      }
    });
  }
  //2,5
  makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launch(launchUri.toString());
  }

  //2.1.1.
  setBkashPaymentAgreement() {
    Navigator.of(Get.overlayContext!).push(
      BkashAgreementDialog(
        onNegativeAgreeClick: (){
          Get.back();//cancel aggrement dialog
          isPaymentProcessing.value = false;
        },
        onPositiveAgreeClick: () {
          isPaymentProcessing.value = true;
          telemedicineRepository?.makeBkashPayment(AllUrl.getMakePaymentWithBkashUrl(agentId: agentDetailsDto.value.id.toString(), beneficiaryId: agentDetailsDto.value.id.toString(), featureType: telemedicineFeatureType, merchantInvoiceNumber: Random().nextInt(90000) + 10000)).then((value) => {
            isPaymentProcessing.value = false,
            print('setBkashPaymentAgreement'),
            print(jsonEncode(value)),
            if (value != null && value is BkashMakePaymentResponseDto) {
              isPaymentProcessing.value = false,
              Get.back(),//cancel aggrement dialog
              Navigator.of(Get.overlayContext!).push(
                BkashMakePaymentWebviewDialog(
                  webUrl: value.bkashURL!,
                  onComplete: (BkashPaymentCompleteResponseDto response) {
                    if(response.statusCode == PaymentStatusEnum.PAYMENT_SUCCESS.code) {
                      agentDetailsDto.value.agreementId = response.agreementID!;
                      agentDetailsDto.value.agreementPhoneNumber =  response.payerReference!;
                      CMEDInputDialogs.showPaymentMethodDailog();
                    }
                  }
                )
              )
            } else {
              Get.back(),
              CMEDDialogs.showSingleButtonDialog('error_massage_something_wrong'.tr, buttonBgColor: Colors.red),
            }
          });
        }
      )
    );
  }
  //2.1.2.
  makeBkashPaymentAndCallDoctor() {
    isPaymentProcessing.value = true;
    telemedicineRepository?.makeBkashPayment(AllUrl.getMakePaymentWithBkashUrl(agentId: agentDetailsDto.value.id.toString(), beneficiaryId: agentDetailsDto.value.id.toString(), featureType: telemedicineFeatureType, merchantInvoiceNumber: Random().nextInt(90000) + 10000)).then((value) => {
      isPaymentProcessing.value = false,
      print('makeBkashPaymentAndCallDoctor'),
      print(jsonEncode(value)),
      if (value != null && value is BkashMakePaymentResponseDto) {
        if(value.cmedStatusCode == ReferralStatusEnum.REFERRAL_SUCCESSFUL.code) {
          Get.back(), //remove current dialog
          Navigator.of(Get.overlayContext!).push(
              BkashMakePaymentWebviewDialog(
                  webUrl: value.bkashURL!,
                  onComplete: (BkashPaymentCompleteResponseDto response) {
                    if(response.statusCode == PaymentStatusEnum.PAYMENT_SUCCESS.code) {
                      print('make call');
                      referToTelemedicineByUserId(selectedReferralUserId);
                    } else if(response.statusCode == PaymentStatusEnum.PAYMENT_FAILED.code) {
                      CMEDDialogs.showSingleButtonDialog(response.statusMessage!, buttonBgColor: Colors.red);
                    } else {
                      CMEDToastUtils.showErrorToast(response.statusMessage??'error_massage_something_wrong'.tr);
                    }
                  }
              )
          )
        } else if(value.cmedStatusCode == ReferralStatusEnum.REFERRAL_FAILED.code) {
          CMEDDialogs.showSingleButtonDialog(value.cmedStatusMessage!, onButtonClick: ()=>{Get.back()}),
        } else {
          CMEDDialogs.showSingleButtonDialog(value.cmedStatusMessage!, buttonBgColor: Colors.red, onButtonClick: ()=>{Get.back()}),
        }
      } else {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
      }
    });
  }
  //3.
  cancelBkashAgreement() {
    isPaymentProcessing.value = true;
    telemedicineRepository?.cancelBkashAgreement(AllUrl.getCancelAgreementWithBkashUrl(agentId: agentDetailsDto.value.id?.toInt(), agreementId: agentDetailsDto.value.agreementId)).then((value) => {
      isPaymentProcessing.value = false,
      isEditBkashAgreement.value = false,
      print('cancelBkashAgreement'),
      print(jsonEncode(value)),
      if (value != null && value is CancelAgreementDto) {
        if(value.statusCode == PaymentStatusEnum.PAYMENT_SUCCESS.code) {
          agentDetailsDto.value.agreementId = null,
          agentDetailsDto.value.agreementPhoneNumber = null,
          CMEDToastUtils.showSuccessToast('label_payment_method_remove_successful'.tr),
        } else {
          CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
        }
      } else {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
      }
    });
  }

  callCMED() {
    makePhoneCall(UrlUtils.CMED_PHONE);
  }

  joiningMeeting() async {
    final featureFlags = {
      FeatureFlagEnum.ADD_PEOPLE_ENABLED: false,
      FeatureFlagEnum.ANDROID_SCREENSHARING_ENABLED: false,
      FeatureFlagEnum.AUDIO_FOCUS_DISABLED: false,
      FeatureFlagEnum.AUDIO_MUTE_BUTTON_ENABLED: true,
      FeatureFlagEnum.AUDIO_ONLY_BUTTON_ENABLED: false,
      FeatureFlagEnum.CALENDAR_ENABLED: false,
      FeatureFlagEnum.CAR_MODE_ENABLED: false,
      FeatureFlagEnum.CLOSE_CAPTIONS_ENABLED: false,
      FeatureFlagEnum.CONFERENCE_TIMER_ENABLED: true,
      FeatureFlagEnum.CHAT_ENABLED: true,
      FeatureFlagEnum.FILMSTRIP_ENABLED: false,
      FeatureFlagEnum.FULLSCREEN_ENABLED: true,
      FeatureFlagEnum.HELP_BUTTON_ENABLED: false,
      FeatureFlagEnum.INVITE_ENABLED: false,
      FeatureFlagEnum.IOS_RECORDING_ENABLED: false,
      FeatureFlagEnum.IOS_SCREENSHARING_ENABLED: false,
      FeatureFlagEnum.SPEAKERSTATS_ENABLED: false,
      FeatureFlagEnum.KICK_OUT_ENABLED: false,
      FeatureFlagEnum.LIVE_STREAMING_ENABLED: false,
      FeatureFlagEnum.LOBBY_MODE_ENABLED: false,
      FeatureFlagEnum.MEETING_NAME_ENABLED: false,
      FeatureFlagEnum.MEETING_PASSWORD_ENABLED: false,
      FeatureFlagEnum.NOTIFICATIONS_ENABLED: false,
      FeatureFlagEnum.OVERFLOW_MENU_ENABLED: true,
      FeatureFlagEnum.PIP_ENABLED: true,
      FeatureFlagEnum.PREJOIN_PAGE_ENABLED: false,
      FeatureFlagEnum.RAISE_HAND_ENABLED: false,
      FeatureFlagEnum.REACTIONS_ENABLED: false,
      FeatureFlagEnum.RECORDING_ENABLED: false,
      FeatureFlagEnum.REPLACE_PARTICIPANT: false,
      FeatureFlagEnum.RESOLUTION: FeatureFlagVideoResolution.MD_RESOLUTION,
      FeatureFlagEnum.SECURITY_OPTIONS_ENABLED: false,
      FeatureFlagEnum.SERVER_URL_CHANGE_ENABLED: false,
      FeatureFlagEnum.SETTINGS_ENABLED: false,
      FeatureFlagEnum.TILE_VIEW_ENABLED: true,
      FeatureFlagEnum.TOOLBOX_ALWAYS_VISIBLE: true,
      FeatureFlagEnum.TOOLBOX_ENABLED: true,
      FeatureFlagEnum.VIDEO_MUTE_BUTTON_ENABLED: true,
      FeatureFlagEnum.VIDEO_SHARE_BUTTON_ENABLED: false,
      FeatureFlagEnum.WELCOME_PAGE_ENABLED: false,
    };
    if (!kIsWeb && Platform.isAndroid) {
      featureFlags[FeatureFlagEnum.CALL_INTEGRATION_ENABLED] = false;
    }
    // Define meetings options here
    final options = JitsiMeetingOptions(
      room: 'test1',
      serverURL: null,
      subject: '',
      userDisplayName: currentSelectedUser.value.loggedUserProfile?.firstName,
      userEmail: currentSelectedUser.value.loggedUserProfile?.phone,
      audioOnly: false,
      audioMuted: false,
      videoMuted: false,
      featureFlags: featureFlags,
      token: null,
    );

    await JitsiMeet.joinMeeting(
      options,
      listener: JitsiMeetingListener(
          onOpened: () {
            debugPrint("JitsiMeetingListener - onOpened");
          },
          onClosed: () {
            debugPrint("JitsiMeetingListener - onClosed");
          },
          onError: (error) {
            debugPrint("JitsiMeetingListener - onError: error: $error");
          },
          onConferenceWillJoin: (url) {
            debugPrint(
                "JitsiMeetingListener - onConferenceWillJoin: url: $url");
          },
          onConferenceJoined: (url) {
            debugPrint("JitsiMeetingListener - onConferenceJoined: url:$url");
          },
          onConferenceTerminated: (url, error) {
            debugPrint(
                "JitsiMeetingListener - onConferenceTerminated: url: $url, error: $error");
          },
          onParticipantLeft: (participantId) {
            debugPrint(
                "JitsiMeetingListener - onParticipantLeft: $participantId");
          },
          onParticipantJoined: (email, name, role, participantId) {
            debugPrint("JitsiMeetingListener - onParticipantJoined: "
                "email: $email, name: $name, role: $role, "
                "participantId: $participantId");
          },
          onAudioMutedChanged: (muted) {
            debugPrint(
                "JitsiMeetingListener - onAudioMutedChanged: muted: $muted");
          },
          onVideoMutedChanged: (muted) {
            debugPrint(
                "JitsiMeetingListener - onVideoMutedChanged: muted: $muted");
          },
          onScreenShareToggled: (participantId, isSharing) {
            debugPrint("JitsiMeetingListener - onScreenShareToggled: "
                "participantId: $participantId, isSharing: $isSharing");
          },
          genericListeners: [
            JitsiGenericListener(
                eventName: 'readyToClose',
                callback: (dynamic message) {
                  debugPrint("JitsiMeetingListener - readyToClose callback");
                }),
          ]),
    );
  }

}
