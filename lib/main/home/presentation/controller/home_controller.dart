import 'dart:convert';
import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:cmed_user_app_flutter/enum/facility_enum.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/data/i_telemedicine_repository.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/company_dto.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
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
  var currentSelectedUser = LoggedUserDTO().obs;
  var facilityDTO = FacilityDTO().obs;
  var companyList = <CompanyDTO>[].obs;

  final IDoctorInfoBaseRepository? doctorInfoRepository;
  final IBaseRepository repository;
  final ITelemedicineRepository? telemedicineRepository;

  HomeController(
      {required this.repository,
      this.doctorInfoRepository,
      this.telemedicineRepository,
      familyMemberRepository}) : super(familyMemberRepository: familyMemberRepository);

  @override
  void onInit() {
    super.onInit();
    currentSelectedUser.value = selectedUserDTO!;
    getAvailableDoctorList();
    getFacilities();
    getCompanies();
  }

  setSelectedUserDTO(LoggedUserDTO selectedUserDTO) {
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

  getFacilities() {
    if(getStorage.read(PrefKey.keyFacilityDTO)!=null){
      facilityDTO.value = FacilityDTO.fromJson(getStorage.read(PrefKey.keyFacilityDTO));
    }
    telemedicineRepository
        ?.receiveData(AllUrl.getFacilitiesUrl(ReferralEnum.TELEMEDICINE.name,
            ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.SMALL_PAGE_SIZE))
        .then((value) => {
              if (value != null && value is List<FacilityDTO>)
                {
                  facilityDTO.value = value[0],
                  getStorage.write(PrefKey.keyFacilityDTO, facilityDTO.value.toJson()),
                },
            });
  }

  getCompanies() {
    if(getStorage.read(PrefKey.keyCompanyList)!=null){
      var cList = jsonDecode(getStorage.read(PrefKey.keyCompanyList));
      companyList.value =  List<CompanyDTO>.from(cList.map((model) => CompanyDTO.fromJson(model)));
    }
    telemedicineRepository?.getCompanies(AllUrl.geCompaniesUrl(loggedUserDTO?.id ?? 0)).then((value) => {
      if (value != null && value is List<CompanyDTO>){
        companyList.value = value.where((element) => element.isTelemedicineAllowed??false).toList(),
        getStorage.write(PrefKey.keyCompanyList,  jsonEncode(value.where((element) => element.isTelemedicineAllowed??false).toList())),
      },
    });
  }
}
