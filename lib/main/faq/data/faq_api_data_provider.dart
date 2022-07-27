import 'dart:io';

import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import '../domain/dto/faq_dto.dart';
import 'i_faq_remote_data_provider.dart';

class FaqDataProvider extends GetConnect
    implements IFaqRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder = (list) => List<FaqDTO>.from(
        list.map((x) => FaqDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<List<FaqDTO>> receiveData(String param) async {
    var prescriptions = [
      FaqDTO(
          0,
          'Question: How do I install the app?',
          'Answer: CMED app is currently available on android only. Go to play store, type “CMED” in the search box and press enter. You will find the app. Install the app from there.'),
      FaqDTO(
          0,
          'Question: How do I create an account?',
          'Answer: If you want to create another account, Logout from the app or enter the app on login screen, press “Signup” on the bottom of the page, put in the information required and then press the blue Signup button. Your mobile number will be the Unique Identifier for your account.'),
      FaqDTO(
          0,
          'Question: How do I log in?',
          'Answer: After registration, put the Username (CMED ID) and Password and then press the blue Login button. Note that you must be connected to the internet in order to login successfully'),
      FaqDTO(
          0,
          'Question: What I do, if forgot password?',
          'Answer: Please enter your mobile number, by clicking “Forgot password?”. After that click on “Get OTP”. You will get a code from CMED server on your phone number, Enter the code & it will redirect to the password change the password. Please note that you must have internet connect to change the password & you must input the correct OTP to verify your number.'),
    ];
    return prescriptions;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future<Response<File?>> receiveFaqFile(String path) {
    return get<File?>(path);
  }
}
