import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/base/base_repositroy.dart';

import '../../../../api/api_data_provider.dart';


class LoginRepository implements IBaseRepository{

  final IRemoteDataProvider provider;
  LoginRepository({required this.provider});

  @override
  Future<Type> receiveData()  async {
    final response = await provider.receiveData(AllUrl.getLoginUrl());
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    }else {
      return response.body;
    }
  }

  @override
  Future<Type> sendData(T) async {
    final response = await provider.receiveData(AllUrl.getLoginUrl());
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    }else {
      return response.body;
    }
  }



}