import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';
import '../../login/domain/dto/user_dto.dart';

class SignUpRepository implements IBaseRepository{

  final IDataProvider provider;
  SignUpRepository( this.provider);

  @override
  Future<dynamic> receiveData(String param)  async {
    final response = await provider.receiveData(param);
    if(response == null )return null;
    debugPrint("response:$response");
    if (response.status.hasError) {
       return response.statusCode;
    }else {
      return response.body;
    }
  }

  @override
  Future<Response> sendData(String param,dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    }else {
      return response.body;
    }
  }



}

class ResponseBody {
}