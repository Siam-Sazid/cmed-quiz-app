
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';

abstract class IManageFamilyMemberRemoteDataProvider extends IDataProvider{
 Future receiveFamilyMember(List<FamilyMember> familyMember);
}