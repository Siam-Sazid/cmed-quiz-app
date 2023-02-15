import 'package:cmed_user_app_flutter/main/familymember/addfamilymember/dto/user_dto.dart';
import 'package:cmed_user_app_flutter/main/familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';
import 'package:cmed_user_app_flutter/main/masterdata/utils/master_data_constant.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../../../api/all_url.dart';
import '../../../../../utils/toast_utils.dart';
import '../../../../auth/signup/domain/sign_up_dto.dart';
import '../../dto/family_member_otp_response.dart';

class AddFamilyMemberController extends ManageFamilyMemberController {
  var isUserFound = false.obs;
  var isExistingUser = '';

  late TextEditingController phoneNumController;
   String phoneNumber = '';

  final GlobalKey<FormState> addFamilyMemberFormKey = GlobalKey<FormState>();
  String memberName = '';

  AddFamilyMemberController({required familyMemberRepository}) : super(familyMemberRepository: familyMemberRepository);

  var hasCMEDAccount = 0.obs;
  var isSelectOption = false.obs;
  var isLoadingForUser = false.obs;
  SignUpDTO? signUpDTO;
  FamilyMemberOTPResponse? familyMemberOTPResponse;
  UserDTO? userDTO;

  @override
  void onInit() {
    super.onInit();
    phoneNumController = TextEditingController();

  }

  getUser() {
    if (isLoadingForUser.isTrue) return;
    isLoadingForUser.value = true;
    if (hasCMEDAccount.value == 1) {
      familyMemberRepository?.getUser(AllUrl.getUserByUsernameUrl(phoneNumController.text.trim())).then((value) {
        if (value != null && value is UserDTO) {
          isUserFound.value = true;
          isExistingUser = 'true';
          memberName = value.firstName ?? phoneNumController.value.text;
          userDTO = value;
        } else {
          isUserFound.value = false;
          CMEDToastUtils.showErrorToast('error_massage_user_not_found'.tr);
        }
        isLoadingForUser.value = false;
      });
    }
  }

  getFamilyMemberOTP() {
    if (isExistingUser.isEmpty) {
      userDTO = UserDTO();
    }
    if (isLoading.isTrue) return;
    final isValid = isFormValid();
    if (!isValid) return;
    addFamilyMemberFormKey.currentState!.save();
    isLoading.value = true;
    familyMemberRepository?.getOTP(AllUrl.getFamilyMemberOTP(loggedUserDTO?.username ?? "", phoneNumController.text.trim())).then((value) {
      if (value != null && value is FamilyMemberOTPResponse) {
        familyMemberOTPResponse = FamilyMemberOTPResponse(householdId: value.householdId, validUntil: value.validUntil, verificationCode: value.verificationCode);
        isSuccess.value = true;
      } else {
        isSuccess.value = false;
        CMEDToastUtils.showErrorToast('error_massage_something_wrong'.tr);
      }
      isLoading.value = false;
    });
  }

  bool isFormValid(){
    return addFamilyMemberFormKey.currentState!.validate();
  }

  String? validatePhoneNumber(String value) {
    if (!GetUtils.isPhoneNumber(value)) {
      return 'error_message_invalid_phone'.tr;
    }
    return null;
  }

  bool isRelationshipSelected() {
    return relationDTO.value.value == MasterDataTypeConstant.TYPE_RELATION_SELF_VALUE ? false : true;
  }
}
