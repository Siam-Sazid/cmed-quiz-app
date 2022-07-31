import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import '../../../../base/base_repositroy.dart';


abstract class  IManageFamilyMemberBaseRepository extends IBaseRepository{
  Future receiveFamilyMember(List<FamilyMember> familyMember);
}
