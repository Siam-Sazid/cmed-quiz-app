import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/profile/data/i_profile_data_provider.dart';

import 'i_profile_repository.dart';

class ProfileRepository extends IProfileRepository{
  final IProfileDataProvider provider;
  ProfileRepository(this.provider);

  @override
  Future getLifeStyleProfile(String path) {
    // TODO: implement getLifeStyleProfile
    throw UnimplementedError();
  }

  @override
  Future getMedicalProfile(String path) {
    // TODO: implement getMedicalProfile
    throw UnimplementedError();
  }

  @override
  Future receiveData(String param) {
    // TODO: implement receiveData
    throw UnimplementedError();
  }

  @override
  Future sendData(String param, data) {
    // TODO: implement sendData
    throw UnimplementedError();
  }

  @override
  Future updateProfile(String path, UserProfile profile) {
    // TODO: implement updateProfile
    throw UnimplementedError();
  }
  
}