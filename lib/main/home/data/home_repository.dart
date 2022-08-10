import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../familymember/domain/dto/get_family_member_response_dto.dart';

class HomeRepository extends IBaseRepository {
  final IDataProvider provider;
  HomeRepository(this.provider);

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
  Future sendData(param, data) {
    throw UnimplementedError();
  }
}
