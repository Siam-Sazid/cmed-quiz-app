import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/login_response_dto.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:flutter/foundation.dart';


class LoginRepository implements IBaseRepository{

  final IDataProvider provider;
  LoginRepository( this.provider);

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
  Future<LoggedUserDTO> sendData(String param,dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    }else {
      return response.body;
    }
  }



}