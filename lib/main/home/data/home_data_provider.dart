import 'package:cmed_user_app_flutter/data/local_data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import 'package:get_storage/get_storage.dart';

class HomeDataProvider extends ILocalDataProvider{
  GetStorage getStorage = GetStorage();
  @override
  Future <UserDTO?>receiveData(String param) async  =>  UserDTO();

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }
}