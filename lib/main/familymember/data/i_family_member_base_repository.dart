import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import '../../../../base/base_repositroy.dart';


abstract class  IFamilyMemberBaseRepository extends IBaseRepository{
  Future addFamilyMember(String param,dynamic data);
  Future updateFamilyMember(String param,dynamic data);
  Future getOTP(String param) ;
  Future getUser(String param) ;

}
