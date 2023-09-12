import 'dart:convert';
import 'dart:io';

import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/address/data/i_address_repository.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/address_dto.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:cmed_user_app_flutter/utils/file_utils.dart';
import 'package:cmed_user_app_flutter/utils/toast_utils.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../fileloader/data/image_upload_download_repository.dart';
import '../../../fileloader/domain/image_upload_request_dto.dart';
import '../../../fileloader/domain/image_upload_response_dto.dart';
import '../../../healthscreening/manual/measurementconstants.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../masterdata/utils/master_data_constant.dart';
import '../../../telemedicine/data/telemedicine_repository.dart';
import '../../../useractivity/domain/data/user_activity_repository.dart';
import '../../../useractivity/domain/dto/user_activity.dart';

class PersonalProfileController extends IProfileController {
  List<MasterDataDTO> relationList = [];
  List<MasterDataDTO> bloodGroupList = [];
  List<MasterDataDTO> occupationList = [];

  var isUploading = false.obs;

  var bloodGroup = MasterDataDTO().obs;

  var occupation = MasterDataDTO().obs;

  var remoteAddress = Address().obs;

  var showAbleAddress = "N/A".obs;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController firstNameController;
  var firstName = '';

  late TextEditingController lastNameController;
  var lastName = '';

  late TextEditingController emailController;
  var email = '';

  late TextEditingController nationalIdController;
  var nationalId = '';

  late TextEditingController heightCentimeterController;
  var heightCentimeter = '';

  late TextEditingController heightInchController;
  var heightInch = '';

  late TextEditingController heightFtController;
  var heightFt = '';

  IAddressRepository? addressRepository;
  ImageUploadDownloadRepository? uploadDownloadRepository;
  var uploadingPercent = 0.0.obs;

  PersonalProfileController(
      {this.addressRepository, repository, this.uploadDownloadRepository})
      : super(repository);

  uploadProfilePicture(File f) {
    if (isUploading.value) return;
    sendUserActivity();
    ImageUploadRequestDTO dto = ImageUploadRequestDTO();
    dto.file = f;
    dto.namespace = FileUtils.getFileNameFromFile(f);
    isUploading.value = true;
    uploadDownloadRepository?.uploadWithProgress(
        AllUrl.getImageUploadUrl(), dto.getFormData(), progress: (percent) {
      uploadingPercent.value = percent;
      debugPrint("percent:$percent");
    }).then((value) {
      isUploading.value = false;
      if (value != null) {
        try {
          ImageUploadResponseDTO response =
              ImageUploadResponseDTO.fromJson(value);
          userProfile.value.photo = response.imageUrl;
          updateProfile();
          debugPrint("value:${response.imageUrl}");
        } catch (e) {
          debugPrint("e:$e");
          CMEDToastUtils.showErrorToast(
              'Profile picture upload fail. Please check your internet connection and try again.');
        }
      } else {
        CMEDToastUtils.showErrorToast(
            'Profile picture upload fail. Please check your internet connection and try again.');
      }
    });
  }

  initTextEditorController() {
    firstNameController =
        TextEditingController(text: userProfile.value.firstName);
    lastNameController =
        TextEditingController(text: userProfile.value.lastName);
    emailController = TextEditingController(text: userProfile.value.email);
    nationalIdController =
        TextEditingController(text: userProfile.value.nationalId);
    heightFtController = TextEditingController(
        text: Utils.getFeetFromCentimeter(userProfile.value.height).toString());
    heightInchController = TextEditingController(
        text: Utils.getInchFromCentimeter(userProfile.value.height)
            .toStringAsFixed(1));
    heightCentimeterController =
        TextEditingController(text: userProfile.value.height?.toString() ?? '');
  }

  updateProfile() {
    if (isLoading.isTrue) return;
    sendUserActivity();
    uploadingPercent.value = 0.0;
    if (validateAll() != null) {
      CMEDToastUtils.showErrorToast(validateAll() ?? '');
    } else {
      userProfile.value.firstName = firstNameController.text.trim().isNotEmpty
          ? firstNameController.text.trim()
          : userProfile.value.firstName;
      userProfile.value.lastName = lastNameController.text.trim().isNotEmpty
          ? lastNameController.text.trim()
          : userProfile.value.lastName;
      userProfile.value.email = emailController.text.trim().isNotEmpty
          ? emailController.text.trim()
          : null;
      userProfile.value.nationalId = nationalIdController.text.trim().isNotEmpty
          ? nationalIdController.text.trim()
          : null;
      isLoading.value = true;
      repository
          ?.updateProfile(
              AllUrl.getProfileByUserIdUrl(userProfile.value.userId!),
              userProfile.value)
          .then((value) => {
                isLoading.value = false,
                if (value != null && value is UserProfile){
                    getCustomProfileDataFromRemote(),
                    CMEDToastUtils.showSuccessToast('message_profile_update_successful'.tr)
                }
                else {
                    CMEDToastUtils.showErrorToast('message_profile_update_fail'.tr)
                }
              });
    }
  }

  void getCustomProfileDataFromRemote() async{
    isLoading.value = true;
    repository?.receiveData(AllUrl.getCustomProfileByUserIdUrl(userProfile.value.userId!)).then((value) {
      if(value != null){
        _setUpdatedProfileToLocalStorage(value);
        userProfile.value = value;
        initData();
        isLoading.value = false;
      } else {
        isLoading.value = true;
      }
    });
  }

  void getCustomProfileDataFromLocal() async{
    if(!isLoading.value) {
      userProfile.value = UserProfile.fromJson(getStorage.read(PrefKey.keySelectedUserProfileDTO));
      initData();
    }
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

  initData() {
    initUserProfile(
        LoggedUserDTO.fromJson(getStorage.read(PrefKey.keySelectedUserDTO))
            .loggedUserProfile);
    initTextEditorController();
    getRemoteAddress();
    _generateBloodGroupList();
    _generateRelationList();
    _generateOccupationList();
  }

  getRemoteAddress() {
    if (userProfile.value.presentAddressId == null) return;
    addressRepository
        ?.receiveData(AllUrl.getAddressUrl(userProfile.value.presentAddressId ??
            (loggedUserDTO?.loggedUserProfile?.presentAddressId ?? 0)))
        .then((value) => {
              if (value != null && value is Address)
                {
                  remoteAddress.value = value,
                  if (remoteAddress.value.address?.isNotEmpty ?? false)
                    {
                      showAbleAddress.value = "${remoteAddress.value.address}, ${remoteAddress.value.addressDetails?.getShowAbleAddress() ?? ''}".trim()
                    }
                  else
                    {
                      showAbleAddress.value = remoteAddress.value.addressDetails
                              ?.getShowAbleAddress() ??
                          ''
                    }
                }
              else
                {CMEDToastUtils.showErrorToast('message_address_fail'.tr)}
            });
  }

  void _generateRelationList() {
    relationList.clear();
    if (getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY) != null) {
      var list =
          jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY));
      relationList = List<MasterDataDTO>.from(
          list.map((model) => MasterDataDTO.fromJson(model)));
      try {
        for (MasterDataDTO o in relationList) {
          if (o.value ==
              (userProfile.value.relationWithHouseholdHead ??
                  MasterDataTypeConstant.TYPE_RELATION_SELF_VALUE)) {
            o.isSelected = true;
            relation.value = o;
            return;
          }
        }
      } catch (e) {
        debugPrint("e:$e");
      }
    }
  }

  void _generateOccupationList() {
    occupationList.clear();
    if (getStorage.read(MasterDataTypeConstant.TYPE_OCCUPATION_KEY) != null) {
      var list = jsonDecode(
          getStorage.read(MasterDataTypeConstant.TYPE_OCCUPATION_KEY));
      occupationList = List<MasterDataDTO>.from(
          list.map((model) => MasterDataDTO.fromJson(model)));
      try {
        for (MasterDataDTO o in occupationList) {
          if (o.value == userProfile.value.primaryOccupation) {
            o.isSelected = true;
            occupation.value = o;
            return;
          }
        }
      } catch (e) {
        debugPrint("e:$e");
      }
    }
  }

  void _generateBloodGroupList() {
    bloodGroupList.clear();
    if (getStorage.read(MasterDataTypeConstant.TYPE_BLOOD_GROUP_KEY) != null) {
      var list = jsonDecode(
          getStorage.read(MasterDataTypeConstant.TYPE_BLOOD_GROUP_KEY));
      bloodGroupList = List<MasterDataDTO>.from(
          list.map((model) => MasterDataDTO.fromJson(model)));
      try {
        for (MasterDataDTO bg in bloodGroupList) {
          if (bg.value == userProfile.value.bloodGroup) {
            bg.isSelected = true;
            bloodGroup.value = bg;
            return;
          }
        }
      } catch (e) {
        debugPrint("e:$e");
      }
    }
  }

  String? validateFirstName(String? value) {
    if (GetUtils.isNullOrBlank(value ?? '') ?? false) {
      return 'error_massage_for_first_name'.tr;
    }
    return null;
  }

  String? validateLastName(String? value) {
    if (GetUtils.isNullOrBlank(value ?? '') ?? false) {
      return 'error_massage_for_last_name'.tr;
    }
    return null;
  }

  String? validateNationalId(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    if (!GetUtils.isLengthBetween(value, 10, 17)) {
      return 'error_message_invalid_nid'.tr;
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    if (!GetUtils.isEmail(value)) {
      return 'error_message_invalid_email'.tr;
    }
    return null;
  }

  String? validateHeightInFeet(String value) {
    if (!GetUtils.isNumericOnly(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.HEIGHT_FEET_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_FEET_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateHeightInInch(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.HEIGHT_INCH_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_INCH_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateHeightInCentimeter(String value) {
    if (!GetUtils.isNum(value)) {
      return 'error_message_invalid_range'.tr;
    }
    if (GetUtils.isGreaterThan(
            double.parse(value), MeasurementConstant.HEIGHT_CENTIMETER_MAX) ||
        GetUtils.isLowerThan(
            double.parse(value), MeasurementConstant.HEIGHT_CENTIMETER_MIN)) {
      return 'error_message_invalid_range'.tr;
    }
    return null;
  }

  String? validateAll() {
    if (validateEmail(emailController.text) != null) {
      return validateEmail(emailController.text);
    } else if (validateNationalId(nationalIdController.text) != null) {
      return validateNationalId(nationalIdController.text);
    }
    return null;
  }

  @override
  void onClose() {
    super.onClose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    nationalIdController.dispose();
    heightFtController.dispose();
    heightCentimeterController.dispose();
    heightInchController.dispose();
    //heightFtController.dispose();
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
