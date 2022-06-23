import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_dto.dart';
import '../../../../api/api_data_provider.dart';


class LoginRepository implements IBaseRepository{

  final IRemoteDataProvider provider;
  LoginRepository({required this.provider});

  @override
  Future<List<UserDTO>> receiveData()  async {
    final response = await provider.receiveData(AllUrl.getLoginUrl());
    print("response:$response");
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    }else {
      return response.body;
    }
  }

  @override
  Future<UserDTO> sendData(dynamic data) async {
    final response = await provider.receiveData(AllUrl.getLoginUrl());
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    }else {
      return response.body;
    }
  }



}