import 'dart:convert';
import 'dart:io';

import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../enum/gender_enum.dart';
import '../../../../../utils/file_utils.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../../../utils/utils.dart';
import '../../../../fileloader/data/image_upload_download_repository.dart';
import '../../../../fileloader/domain/image_upload_request_dto.dart';
import '../../../../fileloader/domain/image_upload_response_dto.dart';
import '../../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../../masterdata/utils/master_data_constant.dart';
import '../../../../telemedicine/data/telemedicine_repository.dart';
import '../../../../useractivity/domain/data/user_activity_repository.dart';
import '../../../../useractivity/domain/dto/user_activity.dart';
import '../../../data/i_family_member_base_repository.dart';
import 'manage_family_member_controller.dart';

class EditFamilyMemberController extends ManageFamilyMemberController {
  dynamic argumentData = Get.arguments;
  var familyMember = FamilyMember().obs;
  final IFamilyMemberBaseRepository repository;
  ImageUploadDownloadRepository? uploadDownloadRepository;

  var uploadingPercent = 0.0.obs;
  var isUploading = false.obs;


  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late TextEditingController phoneController;
  var phoneText = '';

  late TextEditingController firstNameController;
  var firstName = '';

  late TextEditingController lastNameController;
  var lastName = '';

  late TextEditingController emailController;
  var email = '';

  List<MasterDataDTO> genderList = [];
  var gender = MasterDataDTO().obs;
  late TextEditingController ageController;

  DateTime? birthDate;

  EditFamilyMemberController({required this.repository,this.uploadDownloadRepository}) : super(familyMemberRepository: repository);

  @override
  void onInit() {
    super.onInit();
    familyMember.value = argumentData[0][FAMILY_MEMBER_ARGUMENT] as FamilyMember;
    initEditTextController();
    _generateRelationList();
    _generateGenderList();
  }

  void initEditTextController() {
    phoneController = TextEditingController(text: familyMember.value.phone);
    firstNameController = TextEditingController(text: familyMember.value.firstNameEn);
    lastNameController = TextEditingController(text: familyMember.value.lastNameEn);
    emailController = TextEditingController(text: familyMember.value.email);
    ageController = TextEditingController(text: familyMember.value.ageInText);
  }

  void _generateRelationList() {
    relationList?.clear();
    if (getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY) != null) {
      var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY));
      relationList = (List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model))).where((element) => element.value != MasterDataTypeConstant.TYPE_RELATION_SELF_VALUE).toList());
      try {
        for (MasterDataDTO o in relationList!) {
          if (o.value == (familyMember.value.relationWithHouseholdHead ?? MasterDataTypeConstant.TYPE_RELATION_SELF_VALUE)) {
            o.isSelected = true;
            relationDTO.value = o;
            return;
          }
        }
      } catch (e) {
        debugPrint("e:$e");
      }
    }
  }

  void _generateGenderList() {
    try {
      genderList.clear();
      for (GenderEnum g in GenderEnum.values) {
        if (g.value == familyMember.value.gender) {
          genderList.add(MasterDataDTO(value: g.value, labelEn: g.genderFull, labelBn: g.genderFullBn, isSelected: true));
          gender.value = MasterDataDTO(value: g.value, labelEn: g.genderFull, labelBn: g.genderFullBn,);
        } else {
          genderList.add(MasterDataDTO(value: g.value, labelEn: g.genderFull, labelBn: g.genderFullBn, isSelected: false));
        }
      }
    } catch (e) {
      debugPrint("e:$e");
    }
  }

  updateMember() {
    if (isLoading.isTrue) return;
    sendUserActivity();
    final isValid = formKey.currentState!.validate();
    if (!isValid) return;
    formKey.currentState!.save();

    if (relationDTO.value.value == null) {
      CMEDToastUtils.showErrorToast('Please select relationship.');
      return;
    }

    isLoading.value = true;
    familyMember.value.phone = phoneController.value.text;
    familyMember.value.firstNameEn = firstNameController.value.text;
    familyMember.value.lastNameEn = lastNameController.value.text;
    familyMember.value.email = emailController.value.text;
    familyMember.value.gender = gender.value.value;
    familyMember.value.relationWithHouseholdHead = relationDTO.value.value;
    familyMember.value.birthday = birthDate?.millisecondsSinceEpoch ?? familyMember.value.birthday;

    FamilyMember updatedMember = familyMember.value;
    updatedMember.genderObj = null;
    updatedMember.bloodGroupObj = null;
    updatedMember.relationWithHouseholdHeadObj = null;
    updatedMember.educationalQualificationObj = null;
    updatedMember.primaryOccupationObj = null;
    updatedMember.educationalQualification ??= 17;
    if (updatedMember.firstNameBn?.isEmpty ?? true) {
      updatedMember.firstNameBn = familyMember.value.firstNameEn;
    }

    if (updatedMember.lastNameBn?.isEmpty ?? true) {
      updatedMember.lastNameBn = familyMember.value.lastNameBn;
    }

    var data = jsonEncode(updatedMember); //for get json value
    familyMemberRepository?.updateFamilyMember(AllUrl.updateFamilyMemberUrl(familyMember.value.id!), updatedMember.toJson()).then((value) {
      if (value != null && value is FamilyMember) {
        FamilyMember fm = value;
        if(selectedUserDTO.value.loggedUserProfile?.userId == fm.userId ){
          updateSelectedUserInLocal(fm);
        }
        getFamilyMember();
        isSuccess.value = true;
        CMEDToastUtils.showSuccessToast('message_family_member_profile_update_successful'.tr);
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;
    });
  }

  uploadProfilePicture(File f) {
    if (isUploading.value) return;
    sendUserActivity();
    ImageUploadRequestDTO dto = ImageUploadRequestDTO();
    dto.file = f;
    dto.namespace = FileUtils.getFileNameFromFile(f);
    isUploading.value = true;
    uploadDownloadRepository?.uploadWithProgress(AllUrl.getImageUploadUrl(), dto.getFormData(), progress: (percent) {
      uploadingPercent.value = percent;
      debugPrint("percent:$percent");
    }).then((value) {
      isUploading.value = false;
      if (value != null) {
        try {
          ImageUploadResponseDTO response = ImageUploadResponseDTO.fromJson(value);
          familyMember.value.photo = response.imageUrl;
         updateMember();
          debugPrint("value:${response.imageUrl}");
        } catch (e) {
          debugPrint("e:$e");
          CMEDToastUtils.showErrorToast('Profile picture upload fail. Please check your internet connection and try again.');
        }
      } else {
        CMEDToastUtils.showErrorToast('Profile picture upload fail. Please check your internet connection and try again.');
      }
    });
  }

  String? validatePhoneNumber(String value) {
    if (!GetUtils.isPhoneNumber(value)) {
      return 'error_message_invalid_phone'.tr;
    }
    return null;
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

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    if (!GetUtils.isEmail(value)) {
      return 'error_message_invalid_email'.tr;
    }
    return null;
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
