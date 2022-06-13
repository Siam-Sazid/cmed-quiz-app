import 'package:cmed_user_app_flutter/api/api_data_provider.dart';
import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:get/get.dart';

import '../domain/dto/user_dto.dart';

class LoginDataProvider<T> extends GetConnect implements IRemoteDataProvider<T>{

  @override
  void  onInit(){
    super.onInit();
    httpClient.defaultDecoder = (val) => UserDTO.fromJson(val as Map<String, dynamic>);
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<Response<T>> receiveData(String path) => get(path);

  @override
  Future<Response<T>> sendData(T data, String path) => post(path, data);

}