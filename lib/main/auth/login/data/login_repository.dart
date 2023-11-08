import 'dart:convert';

import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/login_response_dto.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

import '../../../../api/api_constant.dart';


class LoginRepository implements IBaseRepository{

  final IDataProvider provider;
  LoginRepository( this.provider);

  @override
  Future<LoginResponseDTO?> receiveData(String param)  async {
    try{
      final  response = await provider.receiveData(param);
      if(response==null)return null;
      if (response.status.hasError) {
        switch (response.statusCode) {
          case ApiConstant.RESPONSE_CODE_BAD_CREDENTIAL:
            throw('message_bad_credential'.tr);
          case ApiConstant.RESPONSE_CODE_FORBIDDEN:
            throw('Not authorized to access the requested resource');
          case ApiConstant.RESPONSE_CODE_NOT_FOUND:
            throw('Not found the requested resource');
          case ApiConstant.RESPONSE_CODE_INTERNAL_SERVER_ERROR:
            throw('message_internal_server_error'.tr);
          default:
            throw('Error occurred! Please retry');
        }
      } else {
        return response.body;
      }
    } catch (e){
      debugPrint("$e");
      rethrow;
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