
import 'package:flutter/cupertino.dart';
import 'package:get/get_connect/connect.dart';
import '../../../../data/api_data_provider.dart';


class VerificationCodeForgotPasswordDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
   

  }


  @override
  Future<Response<dynamic>?> receiveData(String path) async {
    initDecoder((data) => data);
    final Response<dynamic>? response = await getData<dynamic>(path);
    if (response != null && response.isOk) {
      debugPrint("response:$response");
    }
    return response;
  }

  @override
  Future<Response<dynamic>> sendData(String path,data) async {
    initDecoder((data) => data);
    return postData<dynamic>(path, data);
  }

    
}