import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:get/get.dart';
import '../../../../../base/base_controller.dart';
import '../../../data/i_family_member_base_repository.dart';

class EditFamilyMemberController extends IBaseController {
  dynamic argumentData = Get.arguments;
  var familyMember = FamilyMember().obs;
  final IFamilyMemberBaseRepository repository;

  EditFamilyMemberController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    familyMember.value = argumentData[0][FAMILY_MEMBER_ARGUMENT] as FamilyMember;
  }
}