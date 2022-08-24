import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../base/base_controller.dart';
import '../../../data/i_family_member_base_repository.dart';
import 'manage_family_member_controller.dart';

class EditFamilyMemberController extends ManageFamilyMemberController {
  dynamic argumentData = Get.arguments;
  var familyMember = FamilyMember().obs;
  final IFamilyMemberBaseRepository repository;

  late TextEditingController phoneController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController ageController;

  EditFamilyMemberController({required this.repository}):super(familyMemberRepository: repository);

  @override
  void onInit() {
    super.onInit();
    familyMember.value = argumentData[0][FAMILY_MEMBER_ARGUMENT] as FamilyMember;
    initEditTextController();
  }

  void initEditTextController() {
    phoneController = TextEditingController(text:familyMember.value.phone);
    firstNameController = TextEditingController(text:familyMember.value.firstNameEn);
    lastNameController = TextEditingController(text:familyMember.value.lastNameEn);
    emailController = TextEditingController(text:familyMember.value.email);
    ageController = TextEditingController(text:familyMember.value.ageInText);
  }
}
