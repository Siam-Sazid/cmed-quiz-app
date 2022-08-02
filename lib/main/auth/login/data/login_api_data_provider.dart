import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/login_response_dto.dart';
import 'package:get/get.dart';

import '../domain/dto/user_dto.dart';

class LoginDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  LoginResponseDTO.fromJson(data));

  }

  @override
  Future<Response<LoginResponseDTO>?> receiveData(String path) => get<LoginResponseDTO>(path);

  @override
  Future<Response<LoggedUserDTO>> sendData(data, String path) => post(path, data);
}
