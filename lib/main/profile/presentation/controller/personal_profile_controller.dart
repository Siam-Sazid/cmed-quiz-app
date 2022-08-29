import 'dart:convert';

import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/address/data/i_address_repository.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/address_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/presentation/controller/i_profile_controller.dart';
import 'package:cmed_user_app_flutter/utils/utils.dart';
import 'package:flutter/material.dart';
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

  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController nationalIdController;
  late TextEditingController heightInchController;
  late TextEditingController heightFtController;

  IAddressRepository? addressRepository;

  PersonalProfileController({this.addressRepository,repository}) : super(repository);

  @override
  void onInit() {
    super.onInit();
    _generateBloodGroupList();
    _generateRelationList();
    _generateOccupationList();
    _getRemoteAddress();
    _initTextEditorController();

  }

  _initTextEditorController(){
    firstNameController = TextEditingController(text:userProfile.value.firstName);
    lastNameController = TextEditingController(text:userProfile.value.lastName);
    emailController = TextEditingController(text:userProfile.value.email);
    nationalIdController = TextEditingController(text:userProfile.value.nationalId);
    heightFtController = TextEditingController(text:Utils.getFeetFromCentimeter(userProfile.value.height).toString());
    heightInchController = TextEditingController(text:Utils.getInchFromCentimeter(userProfile.value.height).toStringAsFixed(1));
  }

  updateProfile(){

  }

  _getRemoteAddress(){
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

  void _generateRelationList(){
    if(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY)!=null) {
      var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_RELATION_KEY));
      relationList = List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model)));
    }
  }

  void _generateOccupationList(){
    if(getStorage.read(MasterDataTypeConstant.TYPE_OCCUPATION_KEY)!=null) {
      var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_OCCUPATION_KEY));
      occupationList = List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model)));
      occupation.value = occupationList?.where((element) => element.value == (userProfile.value.primaryOccupation ?? Utils.DEFAULT_OCCUPATION_VALUE)).single  ?? MasterDataDTO();
    }
  }

  void _generateBloodGroupList(){
    if(getStorage.read(MasterDataTypeConstant.TYPE_BLOOD_GROUP_KEY)!=null) {
      var list = jsonDecode(getStorage.read(MasterDataTypeConstant.TYPE_BLOOD_GROUP_KEY));
      bloodGroupList = List<MasterDataDTO>.from(list.map((model) => MasterDataDTO.fromJson(model)));
      bloodGroup.value = bloodGroupList?.where((element) => element.value == userProfile.value.bloodGroup).single  ?? MasterDataDTO();
    }
  }
}
