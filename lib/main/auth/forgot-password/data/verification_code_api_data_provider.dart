import 'package:get/get_connect/connect.dart';

import '../../../../data/api_data_provider.dart';
import '../../../../env/environment.dart';
import '../../login/domain/dto/user_dto.dart';

class VerificationCodeDataProvider extends GetConnect implements IRemoteDataProvider {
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