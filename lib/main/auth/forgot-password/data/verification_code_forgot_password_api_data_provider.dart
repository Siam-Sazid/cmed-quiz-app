import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/controller/verification_code_controller.dart';
import 'package:cmed_user_app_flutter/main/auth/signup/domain/sign_up_dto.dart';
import 'package:get/get_connect/connect.dart';
import '../../../../api/all_url.dart';
import '../../../../data/api_data_provider.dart';
import '../../../../prefkey/pref_key.dart';
import '../../login/domain/dto/login_response_dto.dart';
import '../../login/domain/dto/user_dto.dart';
import '../../login/domain/dto/user_profile_dto.dart';

class VerificationCodeForgotPasswordDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
   

  }

  @override
  Future receiveData(String path) {
    // TODO: implement receiveData
    throw UnimplementedError();
  }

  @override
  Future sendData(String param, data) {
    // TODO: implement sendData
    throw UnimplementedError();
  }

    
}