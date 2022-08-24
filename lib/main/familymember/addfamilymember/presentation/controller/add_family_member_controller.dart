
import 'package:cmed_user_app_flutter/main/familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../../../api/all_url.dart';
import '../../dto/family_member_otp_response.dart';

class AddFamilyMemberController extends ManageFamilyMemberController {

  late TextEditingController phoneNumController ;
  final GlobalKey<FormState> addFamilyMemberFormKey = GlobalKey<FormState>();


  AddFamilyMemberController({required familyMemberRepository}) : super(familyMemberRepository:familyMemberRepository);

  var hasCMEDAccount = 0.obs;
  var isSelectOption = false.obs;

  @override
  void onInit(){
    super.onInit();
    phoneNumController = TextEditingController();
    getFamilyMemberOTP();
  }

  getFamilyMemberOTP(){
    if(isLoading.isTrue) return;
    final isValid = addFamilyMemberFormKey.currentState!.validate();
    if(!isValid)return;
    addFamilyMemberFormKey.currentState!.save();
    isLoading.value = true;
    familyMemberRepository?.receiveData(AllUrl.getFamilyMemberOTP(loggedUserDTO?.username ?? "",phoneNumController.text.trim())).then((value) {
      if(value != null && value is FamilyMemberOTPResponse){
        isSuccess.value = true;
      }else {
        isSuccess.value = false;
      }
      isLoading.value = false;

    });


  }
  String? validatePhoneNumber(String value){
    if(!GetUtils.isPhoneNumber(value)){
      return 'error_message_invalid_phone'.tr;
    }
    return null;
  }
}