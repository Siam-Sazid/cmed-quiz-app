import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:get/get.dart';

import '../domain/dto/user_dto.dart';

class LoginDataProvider extends GetConnect implements IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder = (list)  => List<UserDTO>.from(list.map((x) => UserDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<Response<List<UserDTO>?>> receiveData(String path) => get<List<UserDTO>?>(path);

  @override
  Future<Response<UserDTO>> sendData(data, String path) => post(path, data);
}
