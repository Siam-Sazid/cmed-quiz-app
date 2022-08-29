import 'dart:convert';

import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/address/data/i_address_repository.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/address_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:get/get.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../../../masterdata/utils/master_data_constant.dart';

class PersonalProfileController extends IProfileController {
  List<MasterDataDTO>? relationList = [];
  List<MasterDataDTO>? bloodGroupList = [];
  List<MasterDataDTO>? occupationList = [];
  var bloodGroup = MasterDataDTO().obs ;
  var occupation = MasterDataDTO().obs ;
  var remoteAddress = Address().obs ;
  var showAbleAddress = "N/A".obs;
  IAddressRepository? addressRepository;

  PersonalProfileController({this.addressRepository,repository}) : super(repository);

  @override
  void onInit() {
    super.onInit();
    generateBloodGroupList();
    generateRelationList();
    generateOccupationList();
    getRemoteAddress();

  }

  updateProfile(){

  }

  getRemoteAddress(){
    addressRepository?.receiveData(AllUrl.getAddressUrl(userProfile.value.presentAddressId ?? (loggedUserDTO?.loggedUserProfile?.presentAddressId??0) )).then((value) => {
      if(value !=null && value is Address){
        remoteAddress.value = value,
        if(remoteAddress.value.address?.isNotEmpty??false){
          showAbleAddress.value = "${remoteAddress.value.address}, ${remoteAddress.value.addressDetails?.getShowAbleAddress() ??''}"
        }else {
          showAbleAddress.value =  remoteAddress.value.addressDetails?.getShowAbleAddress()??''
        }
      }
    });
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
