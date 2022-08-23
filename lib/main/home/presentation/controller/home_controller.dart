import 'package:age_calculator/age_calculator.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../familymember/data/i_family_member_base_repository.dart';
import '../../../familymember/domain/dto/family_member_dto.dart';
import '../../data/i_doctor_info_base_repository.dart';

class HomeController extends IBaseController{
  var doctorInfoList = [].obs;
  var notificationCount = 0.obs;
  var isProfilePictureError = false.obs;
  var familyMemberList = <FamilyMember>[].obs;
  final IBaseRepository repository;
  final IDoctorInfoBaseRepository? doctorInfoRepository;
  final IFamilyMemberBaseRepository? familyMemberRepository;

  HomeController({required this.repository,this.doctorInfoRepository,this.familyMemberRepository});


  @override
  void onInit() {
    super.onInit();
    getAvailableDoctorList();
    getFamilyMember();
  }

  getFamilyMember(){
    familyMemberRepository?.receiveData(AllUrl.getFamilyMembersUrl(loggedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE)).then((value){
      debugPrint("value:$value");
      if(value!=null) {
        DateTime dateTime;
        for (FamilyMember f in value){
          dateTime = DateTime.fromMillisecondsSinceEpoch(f.birthday??0);
          f.ageInText = "${AgeCalculator.age(dateTime).years}";
        }
        familyMemberList.value = value;
      }
    });
  }


  getAvailableDoctorList() {
    if (isLoading.isTrue) return;
       isLoading.value = true;
       doctorInfoRepository?.receiveData(AllUrl.getAvailableDoctorListUrl()).then((value) {
       isLoading.value = false;
       doctorInfoList.value = value;
       debugPrint("value:$value");
    });
  }

}