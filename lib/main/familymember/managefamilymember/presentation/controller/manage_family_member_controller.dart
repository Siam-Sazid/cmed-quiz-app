import 'dart:convert';
import 'package:age_calculator/age_calculator.dart';
import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:get/get.dart';
import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../enum/gender_enum.dart';
import '../../../../../prefkey/pref_key.dart';
import '../../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../../masterdata/utils/master_data_constant.dart';
import '../../../data/i_family_member_base_repository.dart';
import '../../../domain/dto/family_member_dto.dart';

class ManageFamilyMemberController extends IBaseController {
  var familyMemberList = <FamilyMember>[].obs;
  List<MasterDataDTO>? relationList = [];
  List<MasterDataDTO>? bloodGroupList = [];
  final IFamilyMemberBaseRepository? familyMemberRepository;
  ManageFamilyMemberController({required this.familyMemberRepository});

  @override
  void onInit() {
    super.onInit();
    generateRelationList();
    generateBloodGroupList();
    getFamilyMember();
  }

  getFamilyMember() {
    if(getStorage.read(PrefKey.keyFamilyMemberList)!=null) {
      var fmList = jsonDecode(getStorage.read(PrefKey.keyFamilyMemberList));
      familyMemberList.value =  List<FamilyMember>.from(fmList.map((model) => FamilyMember.fromJson(model)));
    }
    familyMemberRepository?.receiveData(AllUrl.getFamilyMembersUrl(loggedUserDTO?.loggedUserProfile?.userId ?? 0, ApiConstant.DEFAULT_PAGE_NUMBER, ApiConstant.PAGE_SIZE)).then((value) {
      if (value != null) {
        if(relationList == null ||relationList!.isEmpty) {
          generateRelationList();
        }

        if(bloodGroupList == null ||bloodGroupList!.isEmpty) {
          generateBloodGroupList();
        }
        for (FamilyMember f in value) {
          DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(f.birthday ?? 0);
          f.ageInText = "${AgeCalculator.age(dateTime).years}";
          f.relationWithHouseholdHeadObj = relationList?.where((element) => element.value == f.relationWithHouseholdHead).single;
          f.bloodGroupObj = bloodGroupList?.where((element) => element.value == f.bloodGroup).single;
          GenderEnum genderEnum =  GenderEnum.values.where((element) => element.value == f.gender).single;
          f.genderObj = MasterDataDTO(labelEn:genderEnum.genderFull,value: genderEnum.value, labelBn: genderEnum.genderFullBn );
        }
        getStorage.write(PrefKey.keyFamilyMemberList, jsonEncode(value));
        familyMemberList.value = value;
      }
    });
  }

  void generateRelationList(){
    if(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY)!=null) {
      var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY));
      relationList = List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model)));
    }
  }

  void generateBloodGroupList(){
    if(getStorage.read(MasterDataTypeConstant.TYPE_BLOOD_GROUP_KEY)!=null) {
      var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_BLOOD_GROUP_KEY));
      bloodGroupList = List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model)));
    }
  }

}