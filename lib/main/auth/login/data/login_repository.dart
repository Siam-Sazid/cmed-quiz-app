import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import '../../../../data/api_data_provider.dart';


class LoginRepository implements IBaseRepository{

  final IDataProvider provider;
  LoginRepository({required this.provider});

  @override
  Future<List<UserDTO>?> receiveData(String param)  async {
    final response = await provider.receiveData(param);
    if(response==null)return null;
    print("response:$response");
    if (response.status.hasError) {
      return null;
    }else {
      return response.body;
    }
  }

  @override
  Future<UserDTO> sendData(String param,dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    }else {
      return response.body;
    }
  }



}