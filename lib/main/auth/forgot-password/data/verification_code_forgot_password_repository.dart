
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';
import '../../login/domain/dto/login_response_dto.dart';
import '../../login/domain/dto/user_dto.dart';

class VerificationCodeForgotPasswordRepository implements IBaseRepository {

  final IDataProvider provider;

  VerificationCodeForgotPasswordRepository(this.provider);

  @override
  Future<bool?> receiveData(String param) async {
    try{
      final Response<dynamic> response = await provider.receiveData(param);
      if(response==null)return null ;
      if (response.status.hasError) {
        return null;
      }else {
        return response.isOk;
      }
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
  
}