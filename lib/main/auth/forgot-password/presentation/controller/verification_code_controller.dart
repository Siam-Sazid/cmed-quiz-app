import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../signup/domain/sign_up_dto.dart';

class VerificationCodeController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  late TextEditingController otpControllerOne ;
  late TextEditingController otpControllerTwo ;
  late TextEditingController otpControllerThree ;
  late TextEditingController otpControllerFour ;
  late TextEditingController otpControllerFive ;
  late TextEditingController otpControllerSix ;
  dynamic argumentData = Get.arguments;
  var signUpDto = SignUpDTO().obs;

  VerificationCodeController({required this.repository});
  @override
  void onInit(){
    super.onInit();
    otpControllerOne = TextEditingController();
    otpControllerTwo = TextEditingController();
    otpControllerThree = TextEditingController();
    otpControllerFour = TextEditingController();
    otpControllerFive = TextEditingController();
    otpControllerSix = TextEditingController();
    signUpDto.value = argumentData['signUpDTO'];
    debugPrint(signUpDto.value.toString());

  }

  registerUser(){
    // UserProfile()
    var token = otpControllerOne.text.trim() + otpControllerTwo.text.trim() + otpControllerThree.text.trim() + otpControllerFour.text.trim() + otpControllerFive.text.trim() + otpControllerSix.text.trim();

    if(isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getSignUpUrl(signUpDto.value,token)).then((value) {
      if(value != null && value is String){
        isSuccess.value = true;
      }else {
        isSuccess.value = false;
      }
      isLoading.value = false;

    });

  }


}