import 'package:cmed_user_app_flutter/main/auth/signup/data/sign_up_repository.dart';
import 'package:get/get_connect/connect.dart';

import '../../../../data/api_data_provider.dart';
import '../../../../env/environment.dart';

class SignUpDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();

    initDecoder((data) =>  data);
  }

  @override
  Future<Response<String>?> receiveData(String path)  async {
    final Response<String>? response = await postData(path, "");
    if(response != null && response.isOk ){

    }
    return response ;

  }

    @override
    Future<Response<ResponseBody>> sendData(data, String path) => post(path, data);
  }
