import 'dart:convert';

import 'package:age_calculator/age_calculator.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/notification/data/i_notification_base_repository.dart';
import 'package:cmed_user_app_flutter/main/notification/domain/dto/unseen_notification_count_dto.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../familymember/data/i_family_member_base_repository.dart';
import '../../../familymember/domain/dto/family_member_dto.dart';
import '../../../familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../masterdata/utils/master_data_constant.dart';
import '../../data/i_doctor_info_base_repository.dart';

class HomeController extends ManageFamilyMemberController {
  var doctorInfoList = [].obs;
  var notificationCount = 0.obs;
  var isProfilePictureError = false.obs;
  final IDoctorInfoBaseRepository? doctorInfoRepository;
  final INotificationBaseRepository? notificationBaseRepository;
  var currentSelectedUser = LoggedUserDTO().obs;

  final IBaseRepository repository;

  HomeController(
      {required this.repository,
      this.doctorInfoRepository,
      this.notificationBaseRepository,
     familyMemberRepository}) : super(familyMemberRepository: familyMemberRepository);

  @override
  void onInit() {
    super.onInit();
    currentSelectedUser.value = selectedUserDTO!;
    getAvailableDoctorList();
    getFamilyMember();
    getNotificationCount();
  }


  setSelectedUserDTO(LoggedUserDTO selectedUserDTO){
    currentSelectedUser.value = selectedUserDTO;
    getStorage.write(PrefKey.keySelectedUserDTO, selectedUserDTO.toJson());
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

  void getNotificationCount () {
    notificationBaseRepository?.receiveUnseenNotificationCount(AllUrl.getUnseenNotificationCount(currentSelectedUser.value.loggedUserProfile?.userId ?? -1)).then((value) {
      notificationCount.value = (value as UnviewedNotificationDTO).unviewed ?? 0;
      debugPrint(notificationCount.value.toString());

    });
  }
}
