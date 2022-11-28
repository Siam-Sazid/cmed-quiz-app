import 'package:cmed_user_app_flutter/main/auth/login/presentation/view/login_page.dart';
import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:cmed_user_app_flutter/widget/dialog/cmed_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import '../../../api/api_constant.dart';
import '../addfamilymember/dto/family_member_otp_response.dart';
import '../domain/dto/get_family_member_response_dto.dart';
import 'i_family_member_remote_data_provider.dart';

class FamilyMemberDataProvider extends IFamilyMemberRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => GetFamilyMemberResponseDTO.fromJson(data),checkVersionUpdate: true);
  }

  @override
  Future<Response<dynamic>?> addFamilyMember(String path, dynamic data) async {
    initDecoder((data) => data);
    final Response<dynamic>? response = await postDataWithAuthorization(path, data);

    if (response != null && response.isOk) {
      debugPrint("response:$response");
    }
    return response;
  }

  @override
  Future<Response<dynamic>?> receiveData(String path) async {
    initDecoder((data) => data,checkVersionUpdate: true);
    return await getDataWithAuthorization(path);
  }

  @override
  Future sendData(String param, data) {
    // TODO: implement sendData
    throw UnimplementedError();
  }

  @override
  Future<Response<FamilyMember>?> updateFamilyMember(String path, dynamic data) async {
    initDecoder((data) => FamilyMember.fromJson(data));
    final Response<FamilyMember>? response = await patchDatawithAuthorization<FamilyMember>(path, data);

    if (response != null && response.isOk) {
      debugPrint("response:$response");
    }
    return response;
  }

  @override
  Future<Response<FamilyMemberOTPResponse>?> getOTP(String path) async {
    initDecoder((data) => FamilyMemberOTPResponse.fromJson(data));
    final Response<FamilyMemberOTPResponse>? response = await getDataWithAuthorization<FamilyMemberOTPResponse>(path);
    if (response != null && response.isOk) {
      debugPrint("response:$response");
    }
    return response;
  }

  @override
  Future<Response<UserDTO>?> getUser(String path) async {
    initDecoder((data) => UserDTO.fromJson(data));
    final Response<UserDTO>? response = await getDataWithAuthorization<UserDTO>(path);
    if (response != null && response.isOk) {
      debugPrint("response:$response");
    }
    return response;
  }
}
