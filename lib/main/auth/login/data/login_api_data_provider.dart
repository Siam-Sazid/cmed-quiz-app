import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/login_response_dto.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/prefkey/pref_key.dart';
import 'package:get/get.dart';
import '../domain/dto/user_dto.dart';

class LoginDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  LoginResponseDTO.fromJson(data));
  }

  @override
  Future<Response<LoginResponseDTO>?> receiveData(String path) async {
    initDecoder((data) =>  LoginResponseDTO.fromJson(data), checkResponseStatusCode: true);
    final Response<LoginResponseDTO>? response = await getData<LoginResponseDTO>(path);
    if(response != null && response.isOk && response.body?.accessToken!=null){
      getStorage.write(PrefKey.keyAccessToken,response.body?.accessToken);
      initDecoder((data) =>  UserProfile.fromJson(data));
     final Response<UserProfile>? profileResponse = await getDataWithAuthorization<UserProfile>(AllUrl.getProfileUrl());
     response.body?.loggedUserProfile = profileResponse?.body;
    }
   return response;
  }

  @override
  Future<Response<LoggedUserDTO>> sendData(String path,data) => postData(path, data);
}
