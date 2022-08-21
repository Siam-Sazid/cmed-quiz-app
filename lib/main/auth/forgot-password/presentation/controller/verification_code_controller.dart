import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class VerificationCodeController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  late TextEditingController otpControllerOne ;
  late TextEditingController otpControllerTwo ;

  VerificationCodeController({required this.repository});
  @override
  void onInit(){
    super.onInit();
    otpControllerOne = TextEditingController();
    otpControllerTwo = TextEditingController();
  }

  registerUser(){
    // UserProfile()
    var a = otpControllerOne.text.trim() + otpControllerTwo.text.trim();
  }


}