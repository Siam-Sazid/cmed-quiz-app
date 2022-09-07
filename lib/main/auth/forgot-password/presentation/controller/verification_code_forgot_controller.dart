import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../utils/toast_utils.dart';


class VerificationCodeForgotController extends IBaseController {
  var isLoggedIn = false.obs;
  var isSendOtpVisible = false.obs;
  var isButtonVisible = false.obs;
  final IBaseRepository repository;
  final GlobalKey<FormState> otpVerificationFormKey = GlobalKey<FormState>();

  dynamic argumentData = Get.arguments;
  var phoneNumber;
  var otp;

  VerificationCodeForgotController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    phoneNumber =argumentData['phoneNumber'];

  }

  registerUser() {
    if (isLoading.isTrue) return;
    otpVerificationFormKey.currentState!.save();
    isLoading.value = true;
    repository.receiveData(AllUrl.getOTPVerify(otp,phoneNumber)).then((value) {
      if (value != null && value is String) {

        isSuccess.value = true;
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_message_otp_dose_not_match'.tr);
      }
      isLoading.value = false;
    });
  }

}
