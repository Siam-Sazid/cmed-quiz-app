import 'package:cmed_user_app_flutter/api/api_constant.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/connect.dart';
import 'package:jwt_decode/jwt_decode.dart';
import '../../../../api/all_url.dart';
import '../../../../data/api_data_provider.dart';
import '../../../../prefkey/pref_key.dart';
import '../../../../utils/toast_utils.dart';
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
  Future<Response<dynamic>?> receiveData(String path) async {
    initDecoder((data) => data);
    final Response<dynamic>? response = await getData<dynamic>(path);
    if (response != null && response.isOk) {
      debugPrint("response:$response");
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
        LoggedUserDTO? loggedUserDTO = LoggedUserDTO.fromJson(Jwt.parseJwt(response.body!.accessToken!));
        final Response<UserProfile>? profileResponse = await getDataWithAuthorization<UserProfile>(AllUrl.getCustomProfileByUserIdUrl(loggedUserDTO.id));
        response.body?.loggedUserProfile = profileResponse?.body;
        response.body?.reasonCode = response.statusCode;
        CMEDToastUtils.showSuccessToast('title_sign_up_success'.tr);
      }else if(response != null && response.statusCode == ApiConstant.RESPONSE_CODE_FORBIDDEN){
        CMEDToastUtils.showErrorToast('error_message_otp_dose_not_match'.tr);
      }else {
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      return response;
    }


}