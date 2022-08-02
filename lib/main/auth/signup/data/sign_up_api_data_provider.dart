import 'package:get/get_connect/connect.dart';

import '../../../../data/api_data_provider.dart';
import '../../login/domain/dto/user_dto.dart';

class SignUpDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    // httpClient.defaultDecoder = (list)  => List<UserDTO>.from(list.map((x) => UserDTO.fromJson(x)));
    initDecoder((data) =>  List<UserDTO>.from(data.map((x) => UserDTO.fromJson(x))));
  }

  @override
  Future<Response<List<UserDTO>?>> receiveData(String path) => get<List<UserDTO>?>(path);

  @override
  Future<Response<UserDTO>> sendData(data, String path) => post(path, data);
}