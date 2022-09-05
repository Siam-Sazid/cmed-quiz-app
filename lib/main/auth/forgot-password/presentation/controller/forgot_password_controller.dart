import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../api/all_url.dart';
import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';
import '../../../../../utils/toast_utils.dart';
import '../../domain/dto/forgot_password_dto.dart';

class ForgotPasswordController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;
  late TextEditingController phoneNumController ;

  ForgotPasswordController({required this.repository});

  @override
  onInit(){
    super.onInit();
    phoneNumController = TextEditingController();
  }


  getOtp() {
    isLoading.value = true;
    repository.receiveData(AllUrl.getForgotPasswordOTP(phoneNumController.text.trim())).then((value) {
      if(value != null && value is ForgotPasswordOTPResponse){
        isSuccess.value = true;
      }else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;

    });
  }

}