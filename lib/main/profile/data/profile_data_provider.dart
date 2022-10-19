import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'i_profile_data_provider.dart';

class ProfileDataProvider extends IProfileDataProvider{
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
  Future<Response<UserProfile?>?> receiveData(String path) async {
    initDecoder((data) => UserProfile.fromJson(data));
    final Response<UserProfile>? response = await getDataWithAuthorization<UserProfile>(path);
    debugPrint("response:$response");
    return response;
  }

  @override
  Future sendData(String param, data) {
    // TODO: implement sendData
    throw UnimplementedError();
  }

  @override
  Future <Response<UserProfile>?>updateProfile(String path, UserProfile profile) async {
    initDecoder((data) => UserProfile.fromJson(data));
    Response<UserProfile>? response  = await patchDataWithAuthorization<UserProfile>(path,data:profile.toJson());
    debugPrint("response:$response");
    return response;
  }

}