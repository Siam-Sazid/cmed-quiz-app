import 'dart:convert';

import 'package:age_calculator/age_calculator.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../familymember/data/i_family_member_base_repository.dart';
import '../../../familymember/domain/dto/family_member_dto.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../masterdata/utils/master_data_constant.dart';
import '../../data/i_doctor_info_base_repository.dart';

class HomeController extends IBaseController {
  var doctorInfoList = [].obs;
  var notificationCount = 0.obs;
  var isProfilePictureError = false.obs;
  var familyMemberList = <FamilyMember>[].obs;
  final IBaseRepository repository;
  final IDoctorInfoBaseRepository? doctorInfoRepository;
  final IFamilyMemberBaseRepository? familyMemberRepository;
  List<MasterDataDTO>? relationList = [];

  HomeController(
      {required this.repository,
      this.doctorInfoRepository,
      this.familyMemberRepository});

  @override
  void onInit() {
    super.onInit();
    getAvailableDoctorList();
    getFamilyMember();
  }

  getFamilyMember() {
    if(getStorage.read(PrefKey.keyFamilyMemberList)!=null) {
      var fmList = jsonDecode(getStorage.read(PrefKey.keyFamilyMemberList));
      familyMemberList.value =  List<FamilyMember>.from(fmList.map((model) => FamilyMember.fromJson(model)));
    }
    familyMemberRepository?.receiveData(AllUrl.getFamilyMembersUrl(loggedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE)).then((value) {
      if (value != null) {
        if(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY)!=null) {
          var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY));
          relationList = List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model)));
        }
        for (FamilyMember f in value) {
          DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(f.birthday ?? 0);
          f.ageInText = "${AgeCalculator.age(dateTime).years}";
          f.relationWithHouseholdHeadObj = relationList?.where((element) => element.value == f.relationWithHouseholdHead).single;
        }
        getStorage.write(PrefKey.keyFamilyMemberList, jsonEncode(value));
        familyMemberList.value = value;
      }
    });
  }

  getAvailableDoctorList() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    doctorInfoRepository
        ?.receiveData(AllUrl.getAvailableDoctorListUrl())
        .then((value) {
      isLoading.value = false;
      doctorInfoList.value = value;
      debugPrint("value:$value");
    });
  }
}
