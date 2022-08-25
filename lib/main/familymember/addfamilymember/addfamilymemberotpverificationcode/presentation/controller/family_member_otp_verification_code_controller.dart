import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/family_member_otp_response.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../../base/base_controller.dart';
import '../../../../../../base/base_repositroy.dart';

class FamilyMemberOtpVerificationCodeController extends IBaseController {
  var isLoggedIn = false.obs;
  var tokenMatch = ''.obs;
  final IBaseRepository repository;

  final GlobalKey<FormState> otpVerificationFormKey = GlobalKey<FormState>();

  late TextEditingController otpControllerOne;

  late TextEditingController otpControllerTwo;

  late TextEditingController otpControllerThree;

  late TextEditingController otpControllerFour;

  late TextEditingController otpControllerFive;

  late TextEditingController otpControllerSix;
  // late TextEditingController phoneNumber;

  dynamic argumentData = Get.arguments;
  var familyMemberOtpResponse = FamilyMemberOTPResponse().obs;
  var phoneNumber;
  var houseHoldId;

  FamilyMemberOTPResponse? familyMemberOTPResponse;


  FamilyMemberOtpVerificationCodeController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    otpControllerOne = TextEditingController();
    otpControllerTwo = TextEditingController();
    otpControllerThree = TextEditingController();
    otpControllerFour = TextEditingController();
    otpControllerFive = TextEditingController();
    otpControllerSix = TextEditingController();
    phoneNumber =argumentData['phoneNumber'];
    familyMemberOtpResponse.value = argumentData['familyMemberOtpResponse'];
    debugPrint(familyMemberOtpResponse.value.toString());
    houseHoldId = familyMemberOtpResponse.value.householdId;
  }

  otpCheck() {
    var token = otpControllerOne.text.trim() +
        otpControllerTwo.text.trim() +
        otpControllerThree.text.trim() +
        otpControllerFour.text.trim() +
        otpControllerFive.text.trim() +
        otpControllerSix.text.trim();
    if(token == familyMemberOtpResponse.value.verificationCode){
      tokenMatch.value = 'true';
    }
    else {
      tokenMatch.value = 'false';
    }
    if (isLoading.isTrue) return;
    otpVerificationFormKey.currentState!.save();
    isLoading.value = true;



  }


}
