import 'package:cmed_user_app_flutter/main/auth/forgot-password/presentation/controller/verification_code_controller.dart';
import 'package:cmed_user_app_flutter/main/auth/signup/domain/sign_up_dto.dart';
import 'package:get/get_connect/connect.dart';
import '../../../../../data/api_data_provider.dart';


class FamilyMemberVerificationCodeDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();

  }

  @override
  Future<Response<dynamic>?> receiveData(String path) async  {
  }

    @override
    Future<Response<dynamic>?> sendData(String path,data) async  {

    }
}