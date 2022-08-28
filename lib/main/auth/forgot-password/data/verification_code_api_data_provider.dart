import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/controller/verification_code_controller.dart';
import 'package:cmed_user_app_flutter/main/auth/signup/domain/sign_up_dto.dart';
import 'package:get/get_connect/connect.dart';
import '../../../../api/all_url.dart';
import '../../../../data/api_data_provider.dart';
import '../../../../prefkey/pref_key.dart';
import '../../login/domain/dto/login_response_dto.dart';
import '../../login/domain/dto/user_dto.dart';
import '../../login/domain/dto/user_profile_dto.dart';

class VerificationCodeDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  List<LoggedUserDTO>.from(data.map((x) => LoggedUserDTO.fromJson(x))));

  }

  @override
  Future<Response<LoginResponseDTO>?> receiveData(String path) async  {
    initDecoder((data) =>  LoginResponseDTO.fromJson(data));
    final Response<LoginResponseDTO>? response = await postData<LoginResponseDTO>(path, SignUpDTO);
    if(response != null && response.isOk && response.body?.accessToken!=null){
      getStorage.write(PrefKey.keyAccessToken,response.body?.accessToken);
      initDecoder((data) =>  UserProfile.fromJson(data));
      final Response<UserProfile>? profileResponse = await getDataWithAuthorization<UserProfile>(AllUrl.getProfileUrl());
      response.body?.loggedUserProfile = profileResponse?.body;
    }
    return response;
  }

    @override
    Future<Response<LoginResponseDTO>?> sendData(String path,data) async  {
       initDecoder((data) =>  LoginResponseDTO.fromJson(data));
      final Response<LoginResponseDTO>? response = await postData<LoginResponseDTO>(path,data);
      if(response != null && response.isOk && response.body?.accessToken!=null){
        getStorage.write(PrefKey.keyAccessToken,response.body?.accessToken);
        initDecoder((data) =>  UserProfile.fromJson(data));
        final Response<UserProfile>? profileResponse = await getDataWithAuthorization<UserProfile>(AllUrl.getProfileUrl());
        response.body?.loggedUserProfile = profileResponse?.body;
      }
      return response;
    }
}