import 'package:cmed_user_app_flutter/base/base_repositroy.dart';

import '../../auth/login/domain/dto/user_profile_dto.dart';

abstract class IProfileRepository extends IBaseRepository{
  Future getMedicalProfile(String path);
  Future getLifeStyleProfile(String path);
  Future updateProfile(String path,UserProfile profile);
}