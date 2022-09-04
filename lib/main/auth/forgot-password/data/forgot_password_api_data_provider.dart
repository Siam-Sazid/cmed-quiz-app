import 'package:flutter/cupertino.dart';
import 'package:get/get_connect/connect.dart';

import '../../../../data/api_data_provider.dart';
import '../../signup/data/sign_up_repository.dart';
import '../domain/dto/forgot_password_dto.dart';

class ForgotPasswordDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => data);
  }

  @override
  Future<Response<dynamic>?> receiveData(String path) async {
    initDecoder((data) =>  ForgotPasswordOTPResponse.fromJson(data));
    final Response<dynamic>? response = await getData<dynamic>(path);
    if (response != null && response.isOk) {
      debugPrint("response:$response");
    }
    return response;
  }



  @override
  Future<Response<ResponseBody>> sendData( String path,data) =>
      post(path, data);
}