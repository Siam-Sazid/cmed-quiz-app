
import 'package:cmed_user_app_flutter/main/familymember/managefamilymember/presentation/controller/manage_family_member_controller.dart';

import '../../../data/i_family_member_base_repository.dart';

class AddFamilyMemberApprovalCodeController extends ManageFamilyMemberController {
  final IFamilyMemberBaseRepository repository;
  AddFamilyMemberApprovalCodeController({required this.repository}) : super(familyMemberRepository: repository);
}