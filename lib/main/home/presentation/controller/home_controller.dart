import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../base/base_repositroy.dart';
import '../../../familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';
import '../../data/i_doctor_info_base_repository.dart';

class HomeController extends ManageFamilyMemberController {
  var doctorInfoList = [].obs;
  var notificationCount = 0.obs;
  var isProfilePictureError = false.obs;
  final IDoctorInfoBaseRepository? doctorInfoRepository;
  var currentSelectedUser = LoggedUserDTO().obs;

  final IBaseRepository repository;

  HomeController(
      {required this.repository,
      this.doctorInfoRepository,
     familyMemberRepository}) : super(familyMemberRepository: familyMemberRepository);

  @override
  void onInit() {
    super.onInit();
    currentSelectedUser.value = selectedUserDTO!;
    getAvailableDoctorList();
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
}
