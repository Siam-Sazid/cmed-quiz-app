import 'package:cmed_user_app_flutter/main/auth/signup/data/sign_up_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get_connect/connect.dart';

import '../../../../data/api_data_provider.dart';
import '../../../../env/environment.dart';

class SignUpDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => data);
  }

  @override
  Future<Response<dynamic>?> receiveData(String path) async {
    final Response<dynamic>? response = await postData(path, null);
    if (response != null && response.isOk) {
      debugPrint("response:$response");
    }
    return response;
  }

  @override
  Future<Response<ResponseBody>> sendData( String path,data) =>
      post(path, data);
}
