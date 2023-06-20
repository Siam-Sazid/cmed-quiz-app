import 'dart:convert';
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
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_repositroy.dart';
import '../../../../enum/blood_group_enum.dart';
import '../../../../enum/call_type_enum.dart';
import '../../../../enum/service_name_enum.dart';
import '../../../../enum/status_code_enum.dart';
import '../../../../utils/utils.dart';
import '../../../../widget/bottomsheet/bottom_sheet_navigator.dart';
import '../../../../widget/dialog/cmed_dialog.dart';
import '../../../../widget/dialog/cmed_input_dialog.dart';
import '../../../familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';
import '../../../telemedicine/domain/dto/bkash_make_payment_response_dto.dart';
import '../../../telemedicine/domain/dto/bkash_payment_complete_response_dto.dart';
import '../../../telemedicine/domain/dto/cancel_agreement_dto.dart';
import '../../../telemedicine/domain/dto/post_refer_request_dto.dart';
import '../../../telemedicine/domain/dto/refer_dto.dart';
import '../../../telemedicine/domain/dto/refer_status_dto.dart';
import '../../../telemedicine/presentation/view/bkash_agreement_dialog.dart';
import '../../../telemedicine/presentation/view/bkash_make_payment_webview_dialog.dart';

class HomeController extends ManageFamilyMemberController {
  var doctorInfoList = [].obs;
  var notificationCount = 0.obs;
  final INotificationBaseRepository? notificationBaseRepository;

  var facilityDTO = FacilityDTO().obs;
  var companyList = <CompanyDTO>[].obs;
  var selectedCompanyDTO = CompanyDTO().obs;
  var savedCompanyDTO = CompanyDTO().obs;
  var companyDropdownList = <MasterDataDTO>[].obs;

  var isAssignToMultipleCompany = false.obs;
  var isDoNotAskMeAgain = false.obs;
  var isLoadingAds = false.obs;
  var isEnglishLanguage = true.obs;
  var isDrawerLogoVisible = false.obs;

  var isAssignToCompany = false.obs;
  var isCallingADoctor = false.obs;
  var isPaymentProcessing = false.obs;
  var isTelemedicineServiceFree = false.obs;
  var isEditBkashAgreement = false.obs;
  var bkashTransectionNumber = "".obs;
  var videoServiceRate = "".obs;
  var audioServiceRate = "".obs;
  var isSelectedCallTypeAudio = Rxn<bool>();
  var referenceCreatedById = 0;
  var isReferring = false;

  final IAdsBaseRepository? adsRepository;
  final IBaseRepository repository;
  final ITelemedicineRepository? telemedicineRepository;
  final IProfileRepository? profileRepository;
  final IBaseRepository? userActivityRepository;

  HomeController({required this.repository, this.adsRepository, this.telemedicineRepository, this.profileRepository, this.notificationBaseRepository, this.userActivityRepository, familyMemberRepository}) : super(familyMemberRepository: familyMemberRepository);

  @override
  void onInit() {
    super.onInit();
    currentSelectedUser.value = selectedUserDTO.value;
    getAvailableDoctorList();
    getNotificationCount();
    isEnglishLanguage.value = getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true;
  }

  bool isDoNotAskMeAgainSelected() {
    if (getStorage.read(PrefKey.keyIsDoNotAskAgain) != null) {
      isDoNotAskMeAgain.value = getStorage.read(PrefKey.keyIsDoNotAskAgain) ?? false;
    }
    if (isDoNotAskMeAgain.value) {
      savedCompanyDTO.value = CompanyDTO.fromJson(getStorage.read(PrefKey.keySavedCompanyDTO));
    }
    return isDoNotAskMeAgain.value;
  }

  setSelectedUserDTO(LoggedUserDTO selectedUserDTO) {
    currentSelectedUser.value = selectedUserDTO;
    getStorage.write(PrefKey.keySelectedUserDTO, selectedUserDTO.toJson());
  }

  getAvailableDoctorList() {
    if (isLoadingAds.isTrue) return;
    isLoadingAds.value = true;
    adsRepository?.receiveData(AllUrl.getAvailableDoctorListUrl()).then((value) {
      isLoadingAds.value = false;
      if (value != null) {
        doctorInfoList.value = value;
      }
    });
  }

  void getNotificationCount() {
    notificationBaseRepository?.receiveUnseenNotificationCount(AllUrl.getUnseenNotificationCount(currentSelectedUser.value.loggedUserProfile?.userId ?? -1)).then((value) {
      if (value is UnviewedNotificationDTO) {
        notificationCount.value = (value).unviewed ?? 0;
      }
    });
  }



  String getBloodGroupFromValue() {
    if (currentSelectedUser.value.loggedUserProfile?.bloodGroup == null) {
      return "N/A";
    }
    for (BloodGroupEnum b in BloodGroupEnum.values) {
      if (b.value == currentSelectedUser.value.loggedUserProfile?.bloodGroup) {
        return getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true ? b.nameEn : b.nameBn;
      }
    }
    return "N/A";
  }

  Future<void> onRefresh() async {
    getNotificationCount();
    getProfile();
  }

  Future<void> getProfile() async {
    profileRepository?.receiveData(AllUrl.getCustomProfileByUserIdUrl(selectedUserDTO.value.loggedUserProfile?.userId?.toInt())).then((value) {
        var userProfile = value as UserProfile;
        selectedUserDTO.value.loggedUserProfile = userProfile;
        currentSelectedUser.value.loggedUserProfile = userProfile;
        getStorage.write(PrefKey.keySelectedUserDTO, selectedUserDTO.value.toJson());
        Logger().i('getProfile');
        Logger().i(value.toJson());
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
    getStorage.write(PrefKey.keyIsEnglishLanguageSelected, !(getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true));
    Get.updateLocale((getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true) ? const Locale('en', 'US') : const Locale('bn', 'BD'));
    isEnglishLanguage.value = getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true;
  }

  sendUserActivity() {
    telemedicineRepository?.getCompanies(AllUrl.geCompaniesUrl(LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO)).loggedUserProfile?.userId ?? 0)).then((value) {
      userActivityRepository?.sendData(AllUrl.sendUserActivityUrl(loggedUserDTO?.id), (UserActivity(appUserId: loggedUserDTO?.id, memberId: _getFamilyMemberId(), companyId: value.where((element) => element.companyId != null).map((e) => e.companyId!).toList(), isUsedApp: false, platform: Utils.getPlatformName())).toJson()).then((value) {});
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
    isCallingADoctor.value = true;

    //get payment details from profile
    profileRepository?.receiveData(AllUrl.getCustomProfileByUserIdUrl(selectedUserDTO.value.loggedUserProfile?.userId?.toInt())).then((value) {
      Logger().i(value.toJson());
      if (value != null && value is UserProfile){
        selectedUserDTO.value.loggedUserProfile = value;
        currentSelectedUser.value.loggedUserProfile = value;
        getStorage.write(PrefKey.keySelectedUserDTO, selectedUserDTO.value.toJson());
        audioServiceRate.value = value.audioServiceRate?.toString()??"";
        videoServiceRate.value = value.videoServiceRate?.toString()??"";

        //get facility, company list and telemedicine status
        telemedicineRepository?.receiveData(AllUrl.getFacilitiesUrl(ReferralEnum.TELEMEDICINE.name, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.SMALL_PAGE_SIZE)).then((value) => {
          if (value != null && value is List<FacilityDTO>){
            facilityDTO.value = value[0],
            telemedicineRepository?.getCompanies(AllUrl.geCompaniesUrl(LoggedUserDTO.fromJson(getStorage.read(PrefKey.keyLoggedUserDTO)).loggedUserProfile?.userId ?? 0)).then((value) => {
              Logger().e(jsonEncode(value)),
              if (value != null && value is List<CompanyDTO>){
                companyList.clear(),
                companyList.value = value.where((element) => (element.isTelemedicineAllowed ?? false)).toList(),
                isAssignToCompany.value = companyList.isNotEmpty,
                isAssignToMultipleCompany.value = companyList.length > 1,
                if (companyList.length == 1) {
                  selectedCompanyDTO.value = companyList.first,
                } else {
                  companyDropdownList.clear(),
                  for (CompanyDTO c in companyList) {
                    companyDropdownList.add(MasterDataDTO(value: c.companyUserId, labelEn: c.companyName, labelBn: c.companyName, extra: c.type)),
                  }
                },

                //check telemedicine status
                telemedicineRepository?.getReferStatus(AllUrl.getReferStatusUrl(userId: currentSelectedUser.value.id)).then((value) => {
                  Logger().i(jsonEncode(value)),
                  isCallingADoctor.value = false,
                  if (value != null && value is ReferStatusDto) {
                    requestPendingCall(value.data?.callType),
                  } else {
                    requestNewCall(),
                  }
                }),
              } else {
                isCallingADoctor.value = false,
                CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
              },
            }),
          } else {
            isCallingADoctor.value = false,
            CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
          }
        });
      } else {
        isCallingADoctor.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
    });
  }

  //1.1.
  requestPendingCall(String? callType) async {
    if (callType == CallTypeEnum.VIDEO.name) {
      CMEDToastUtils.showLoadingToast();
      Future.delayed(const Duration(milliseconds: 3100), () {
        makeVideoCall(currentSelectedUser.value);
      });
    } else if (callType == CallTypeEnum.AUDIO.name) {
      CMEDDialogs.showSingleButtonDialog('error_referral_exists'.tr);
    } else {
      requestNewCall();
    }
  }

  //1.2.
  requestNewCall() async {
    if (!isPaymentProcessing.value) {
      if (!isAssignToCompany.value) {
        showRequestCallDialog(isFreeService: false);
      } else {
        if (isDoNotAskMeAgainSelected()) {
          showRequestCallDialogForCompany(savedCompanyDTO.value);
        } else {
          selectCompanyForTelemedicine();
        }
      }
    }
  }

  //1.2.1.
  selectCompanyForTelemedicine() {
    if (isAssignToMultipleCompany.value) {
      CMEDBottomSheetNavigator.openCompanySelectionBottomSheet((data) {
        MasterDataDTO selectedItem = data;
        selectedCompanyDTO.value = CompanyDTO(companyUserId: selectedItem.value, companyName: selectedItem.labelEn, type: selectedItem.extra, isTelemedicineAllowed: true);
        Future.delayed(Duration.zero, () {
          showRequestCallDialogForCompany(selectedCompanyDTO.value);
        });
      }, companyDropdownList);
    } else {
      showRequestCallDialogForCompany(selectedCompanyDTO.value);
    }
  }

  //1.2.2.
  showRequestCallDialogForCompany(CompanyDTO selectedCompany) {
    referenceCreatedById = selectedCompany.companyUserId??0;
    if (selectedCompany.type?.toString().toUpperCase().startsWith("COMPANY_ADMIN") ?? false) {
      showRequestCallDialog(isFreeService: true);
    } else {
      showRequestCallDialog(isFreeService: false);
    }
  }

  //2.
  showRequestCallDialog({required bool isFreeService}) async {
    isTelemedicineServiceFree.value = isFreeService;
    CMEDInputDialogs.showChooseCallTypeDailog(onPositiveButtonClick: () {
      if (isTelemedicineServiceFree.value) {
        referToTelemedicineByCompany(referenceCreatedById);
      } else {
        checkPaymentAgreement();
      }
    });
  }

  //2.1.
  checkPaymentAgreement() {
    isPaymentProcessing.value = true;
    profileRepository?.receiveData(AllUrl.getCustomProfileByUserIdUrl(currentSelectedUser.value.id)).then((value) => {
      isPaymentProcessing.value = false,
      Logger().d('checkPaymentAgreement'),
      Logger().i(value.toJson()),
      //print(jsonEncode(value)),
      if (value != null && value is UserProfile) {
        if (value.agreementId == null || value.agreementId == ""){
          bkashTransectionNumber.value = "",
          CMEDInputDialogs.showPaymentMethodDailog(),
        } else {
          bkashTransectionNumber.value = value.customerMsisdn??value.payerReference!,
          CMEDInputDialogs.showPaymentMethodDailog(),
        }
      } else {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
      }
    });
  }

  //2.1.1.
  addBkashPaymentAgreement() async{
    Navigator.of(Get.overlayContext!).push(BkashAgreementDialog(
        onNegativeAgreeClick: () {
          Get.back(); //cancel aggrement dialog
          isPaymentProcessing.value = false;
        },
        onPositiveAgreeClick: () {
          isPaymentProcessing.value = true;
          telemedicineRepository?.makeBkashPayment(AllUrl.getMakeAgreementWithBkashUrl(userId: currentSelectedUser.value.loggedUserProfile?.userId, serviceName: ServiceNameEnum.TELEMEDICINE.name, phoneNumber: currentSelectedUser.value.loggedUserProfile?.phone, merchantInvoiceNumber: Random().nextInt(90000) + 10000)).then((value) => {
            isPaymentProcessing.value = false,
            Logger().d('addBkashPaymentAgreement'),
            Logger().i(value),
            if (value != null && value is BkashMakePaymentResponseDto){
              Get.back(), //cancel aggrement page
              Navigator.of(Get.overlayContext!).push(BkashMakePaymentWebviewDialog(
                  webUrl: value.bkashURL!,
                  onComplete: (BkashPaymentCompleteResponseDto response) {
                    if (response.statusCode == PaymentStatusEnum.PAYMENT_SUCCESS.code) {
                      bkashTransectionNumber.value = response.customerMsisdn??response.payerReference!;
                      isEditBkashAgreement.value = false;
                    } else {
                      CMEDDialogs.showSingleButtonDialog(response.statusMessage!, buttonBgColor: Colors.red);
                    }
                  }
              ))
            } else {
              CMEDDialogs.showSingleButtonDialog('error_massage_something_wrong'.tr, buttonBgColor: Colors.red),
            }
          });
        }
    ));
  }

  //3.1.
  makeBkashPaymentAndRefer() async {
    isPaymentProcessing.value = true;
    telemedicineRepository?.makeBkashPayment(AllUrl.getMakePaymentWithBkashUrl(userId: currentSelectedUser.value.loggedUserProfile?.userId, serviceName: ServiceNameEnum.TELEMEDICINE.name, merchantInvoiceNumber: Random().nextInt(90000) + 10000, callType: isSelectedCallTypeAudio.value == true ? CallTypeEnum.AUDIO.name : CallTypeEnum.VIDEO.name, meetingLink: "https://meet.jit.si/${currentSelectedUser.value.loggedUserProfile?.uuid ?? ""}")).then((value) => {
      isPaymentProcessing.value = false,
      print('makeBkashPaymentAndRefer'),
      print(jsonEncode(value)),
      if (value != null && value is BkashMakePaymentResponseDto){
        if (value.cmedStatusCode == ReferralStatusEnum.REFERRAL_SUCCESSFUL.code){
          Navigator.of(Get.overlayContext!).push(BkashMakePaymentWebviewDialog(
              webUrl: value.bkashURL!,
              onComplete: (BkashPaymentCompleteResponseDto response) {
                if (response.statusCode == PaymentStatusEnum.PAYMENT_SUCCESS.code) {
                  Get.back();//cancel payment method dialog
                  startTelemedicineService();
                } else if (response.statusCode == PaymentStatusEnum.PAYMENT_FAILED.code) {
                  CMEDDialogs.showSingleButtonDialog(response.statusMessage!, buttonBgColor: Colors.red);
                } else {
                  CMEDToastUtils.showErrorToast(response.statusMessage ?? 'error_massage_something_wrong'.tr);
                }
              }
          ))
        } else if (value.cmedStatusCode == ReferralStatusEnum.REFERRAL_FAILED.code){
          CMEDDialogs.showSingleButtonDialog(value.cmedStatusMessage!, onButtonClick: () => {Get.back()}),
        } else {
          CMEDDialogs.showSingleButtonDialog(value.cmedStatusMessage!, buttonBgColor: Colors.red, onButtonClick: () => {Get.back()}),
        }
      } else {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
      }
    });
  }

  //3.2.
  referToTelemedicineByCompany(int referenceCreatedById) {
    if (isReferring) return;
    isReferring = true;
    telemedicineRepository?.sendData(AllUrl.sendReferralUrl(), PostReferRequestDTO(_getReferDTO(referenceCreatedById: referenceCreatedById, callType: isSelectedCallTypeAudio.value == true ? CallTypeEnum.AUDIO.name : CallTypeEnum.VIDEO.name, meetingLink: "https://meet.jit.si/${currentSelectedUser.value.loggedUserProfile?.uuid??"8809677221222"}")).toJson()).then((value) => {
      isReferring = false,
      print(jsonEncode(value)),
      if (value != null){
        startTelemedicineService()
      } else {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
      }
    });
  }
  ReferDTO _getReferDTO({required int referenceCreatedById, required  String callType,required String meetingLink}) {
    ReferDTO dto = ReferDTO();
    dto.createdById = referenceCreatedById;
    dto.facilityId = facilityDTO.value.id;
    dto.userId = selectedUserDTO.value.id;
    dto.referTo = ReferralEnum.TELEMEDICINE.name;
    dto.disease = ReferralEnum.OTHER.name;
    dto.reason = ReferralEnum.OTHER.name;
    dto.referStatus = ReferralEnum.WAITING.name;
    dto.appName = "USER_APP";
    dto.callType = callType;
    if(callType ==  CallTypeEnum.VIDEO.name) {
      dto.meetingLink = meetingLink;
    }

    return dto;
  }

  //4.
  startTelemedicineService() {
    if (isSelectedCallTypeAudio.value == false) {
      makeVideoCall(currentSelectedUser.value);
    } else {
      CMEDDialogs.showSingleButtonDialog('message_telemedicine_refer_successful'.tr);
    }
  }

  //4.1.
  makeVideoCall(LoggedUserDTO? loggedUserDTO) async {
    telemedicineRepository?.makeVideoCall(loggedUserDTO);
  }

  //5.
  cancelBkashAgreement() async {
    isPaymentProcessing.value = true;
    telemedicineRepository?.cancelBkashAgreement(AllUrl.getCancelAgreementWithBkashUrl(userId: currentSelectedUser.value.loggedUserProfile?.userId, agreementId: currentSelectedUser.value.loggedUserProfile?.agreementId)).then((value) => {
      isPaymentProcessing.value = false,
      print('cancelBkashAgreement'),
      print(jsonEncode(value)),
      if (value != null && value is CancelAgreementDto){
        if (value.statusCode == PaymentStatusEnum.PAYMENT_SUCCESS.code){
          bkashTransectionNumber.value = "",
          isEditBkashAgreement.value = false,
          CMEDToastUtils.showSuccessToast('label_payment_method_remove_successful'.tr),
        } else {
          CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
        }
      } else {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr),
      }
    });
  }

  makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launch(launchUri.toString());
  }

  callCMED() {
    makePhoneCall(UrlUtils.CMED_PHONE);
  }
}
