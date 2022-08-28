import 'dart:convert';

import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:get/get.dart';

import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../masterdata/utils/master_data_constant.dart';

class PersonalProfileController extends IProfileController {
  List<MasterDataDTO>? relationList = [];
  List<MasterDataDTO>? bloodGroupList = [];
  List<MasterDataDTO>? occupationList = [];
  var relation = "".obs ;
  var bloodGroup = MasterDataDTO().obs ;
  var occupation = MasterDataDTO().obs ;
  PersonalProfileController({repository}) : super(repository);

  @override
  void onInit() {
    super.onInit();
    generateBloodGroupList();
    generateRelationList();
    generateOccupationList();

  }

  void generateRelationList(){
    if(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY)!=null) {
      var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY));
      relationList = List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model)));
    }
  }

  void generateOccupationList(){
    if(getStorage.read(MasterDataTypeConstant.TYPE_OCCUPATION_KEY)!=null) {
      var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_OCCUPATION_KEY));
      occupationList = List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model)));
      occupation.value = occupationList?.where((element) => element.value == (userProfile.value.primaryOccupation ?? Utils.DEFAULT_OCCUPATION_VALUE)).single  ?? MasterDataDTO();
    }
  }

  void generateBloodGroupList(){
    if(getStorage.read(MasterDataTypeConstant.TYPE_BLOOD_GROUP_KEY)!=null) {
      var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_BLOOD_GROUP_KEY));
      bloodGroupList = List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model)));
      bloodGroup.value = bloodGroupList?.where((element) => element.value == userProfile.value.bloodGroup).single  ?? MasterDataDTO();
    }
  }
}
