import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../auth/login/domain/dto/user_dto.dart';
import '../addfamilymember/dto/family_member_otp_response.dart';
import '../domain/dto/get_family_member_response_dto.dart';
import 'i_family_member_base_repository.dart';
import 'i_family_member_remote_data_provider.dart';


class FamilyMemberRepository implements IFamilyMemberBaseRepository {
  final IFamilyMemberRemoteDataProvider provider;

  FamilyMemberRepository(this.provider);

  @override
  Future<List<FamilyMember>?> receiveData(String param) async {
    try{
      Response<GetFamilyMemberResponseDTO?>? response = await provider.receiveData(param);
      if(response == null)return null;
      if (response.status.hasError) {
        return null;
      }else {
        return response.body?.content;
      }
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }


  @override
  Future<LoggedUserDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }


  @override
  Future<dynamic> addFamilyMember(String param,dynamic data) async{
    try{
      Response<dynamic>? response = await provider.addFamilyMember(param,data);
      if(response == null)return null;
      if (response.status.hasError) {
        return response.statusCode;
      }else {
        return FamilyMember.fromJson(response.body);
      }
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<FamilyMember?> updateFamilyMember(String param,dynamic data) async {
    try{
      Response<FamilyMember?>? response = await provider.updateFamilyMember(param,data);
      if(response == null)return null;
      if (response.status.hasError) {
        return null;
      }else {
        return response.body;
      }
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<FamilyMemberOTPResponse?> getOTP(String param)  async {
    try{
      Response<FamilyMemberOTPResponse?>? response = await provider.getOTP(param);
      if(response == null)return null;
      if (response.status.hasError) {
        return null;
      }else {
        return response.body;
      }
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<UserDTO?> getUser(String param) async {

    try{
      Response<UserDTO?>? response = await provider.getUser(param);
      if(response == null)return null;
      if (response.status.hasError) {
        return null;
      }else {
        return response.body;
      }
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }
}
