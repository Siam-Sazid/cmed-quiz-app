import 'package:flutter/cupertino.dart';
import 'package:get/get_connect/http/src/response/response.dart';

import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';
import '../domain/dto/forgot_password_dto.dart';


class ForgotPasswordRepository implements IBaseRepository {

  final IDataProvider provider;

  ForgotPasswordRepository(this.provider);

  @override
  Future<ForgotPasswordOTPResponse?> receiveData(String param)  async {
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
  Future<Response> sendData(String param,dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    }else {
      return response.body;
    }
  }
}