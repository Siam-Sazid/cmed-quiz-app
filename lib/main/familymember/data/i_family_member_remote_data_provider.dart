
import 'package:cmed_user_app_flutter/data/data_provider.dart';
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';

import '../../../data/api_data_provider.dart';

abstract class IFamilyMemberRemoteDataProvider extends IRemoteDataProvider{
 Future addFamilyMember(String path,dynamic data);
 Future updateFamilyMember(String path,FamilyMember familyMember);
 Future getOTP(String path);
 Future getUser(String path);
}