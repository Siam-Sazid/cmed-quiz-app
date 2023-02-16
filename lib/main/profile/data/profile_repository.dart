import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/data/i_profile_data_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'i_profile_repository.dart';

class ProfileRepository extends IProfileRepository{
  final IProfileDataProvider provider;
  ProfileRepository(this.provider);

  @override
  Future getLifeStyleProfile(String path) {
    // TODO: implement getLifeStyleProfile
    throw UnimplementedError();
  }

  @override
  Future getMedicalProfile(String path) {
    // TODO: implement getMedicalProfile
    throw UnimplementedError();
  }

  @override
  Future<UserProfile?> receiveData(String path) async {
    try{
      Response<UserProfile?>?response = await provider.receiveData(path);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future sendData(String param, data) {
    // TODO: implement sendData
    throw UnimplementedError();
  }

  @override
  Future<UserProfile?> updateProfile(String path, UserProfile profile) async {
    try{
      Response<UserProfile?>? response = await provider.updateProfile(path,profile);
      if(response == null || response.status.hasError)return null;
        return response.body;
    }catch (e){
      debugPrint("$e");
      return null;
    }

  }

  @override
  Future<UserProfile?> updateCustomProfile(String path, UserProfile profile) async {
    try{
      Response<UserProfile?>? response = await provider.updateProfile(path,profile);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch (e){
      debugPrint("$e");
      return null;
    }

  }
  
}