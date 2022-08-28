import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';

import '../../../data/api_data_provider.dart';

abstract class IProfileDataProvider extends IRemoteDataProvider{
  Future getMedicalProfile(String path);
  Future getLifeStyleProfile(String path);
  Future updateProfile(String path,UserProfile profile);
}