import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../base/base_repositroy.dart';
import '../../../../data/data_provider.dart';

class ResetPasswordRepository implements IBaseRepository {
  final IDataProvider provider;

  ResetPasswordRepository(this.provider);

  @override
  Future<String?> receiveData(String param) async {
    try{
      final  response = await provider.receiveData(param);
      if(response==null)return null;
      if (response.status.hasError) {
        return null;
      }else {
        return response;
      }
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<bool> sendData(String param, dynamic data) async {
    final Response<dynamic> response = await provider.sendData(param, data);
    return response.isOk;
  }
}
