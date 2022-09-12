import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../utils/toast_utils.dart';
import '../../data/forgot_password_repository.dart';
import '../../domain/dto/forgot_password_dto.dart';


class VerificationCodeForgotController extends IBaseController {
  var isLoggedIn = false.obs;
  var isSendOtpVisible = false.obs;
  var isButtonVisible = false.obs;
  final IBaseRepository repository;
  final ForgotPasswordRepository forgotPasswordRepository;
  final GlobalKey<FormState> otpVerificationFormKey = GlobalKey<FormState>();

  dynamic argumentData = Get.arguments;
  var phoneNumber;
  var otp;

  VerificationCodeForgotController({required this.repository,required this.forgotPasswordRepository});

  @override
  void onInit() {
    super.onInit();
    phoneNumber =argumentData['phoneNumber'];

  }

  getOtp() {
    forgotPasswordRepository.receiveData(AllUrl.getForgotPasswordOTP(phoneNumber.value.text)).then((value) {
      if(value != null && value is ForgotPasswordOTPResponse){
        isSuccess.value = true;
      }else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;

    });
  }

  otpVerify() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getOTPVerify(phoneNumber.value.text,otp)).then((value) {
      if (value != null && value is bool && value == true) {
        isSuccess.value = value;
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_message_otp_dose_not_match'.tr);
      }
      isLoading.value = false;
    });

  }

}
