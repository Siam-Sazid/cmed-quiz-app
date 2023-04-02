import 'package:cmed_user_app_flutter/main/useractivity/domain/dto/user_activity.dart';
import 'package:get/get.dart';

import '../../../../data/api_data_provider.dart';

class UserActivityDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => UserActivity.fromJson(data));
  }

  @override
  Future receiveData(String path) async {
    throw UnimplementedError();
  }

  @override
  Future<Response<UserActivity?>?> sendData(String param, data) async {
    initDecoder((data) => UserActivity.fromJson(data));
    var response = await postDataWithAuthorization<UserActivity>(param, data);
    return response;
  }
}
