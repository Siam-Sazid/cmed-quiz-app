import 'package:flutter/cupertino.dart';
import 'package:get/get_connect/connect.dart';
import '../../../../data/api_data_provider.dart';
import '../../login/domain/dto/user_dto.dart';

class ResetPasswordDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  data);
  }
  @override
  Future<Response<dynamic>?> receiveData(String path) async {
    initDecoder((data) => data);
    final Response<dynamic>? response = await postData<dynamic>(path,null);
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