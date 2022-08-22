
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';
import '../../login/domain/dto/login_response_dto.dart';
import '../../login/domain/dto/user_dto.dart';

class VerificationCodeRepository implements IBaseRepository {

  final IDataProvider provider;

  VerificationCodeRepository(this.provider);

  @override
  Future<LoginResponseDTO?> receiveData(String param)  async {
    try{
      final  response = await provider.receiveData(param);
      if(response==null)return null;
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
  Future<LoginResponseDTO?> sendData(String param,dynamic data) async {
    try{
      final  response = await provider.sendData(param,data);
      if(response==null)return null;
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