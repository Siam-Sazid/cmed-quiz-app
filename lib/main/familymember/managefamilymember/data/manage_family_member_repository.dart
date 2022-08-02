import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:flutter/cupertino.dart';

import '../../../auth/login/domain/dto/user_dto.dart';
import 'i_manage_family_member_base_repository.dart';
import 'i_manage_family_member_remote_data_provider.dart';

class ManageFamilyMemberRepository implements IManageFamilyMemberBaseRepository {
  final IManageFamilyMemberRemoteDataProvider provider;

  ManageFamilyMemberRepository(this.provider);

  @override
  Future<List<FamilyMember>?> receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    print("response:$response");
    return response;
  }

  @override
  Future<LoggedUserDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }

  @override
  Future receiveFamilyMember(List<FamilyMember> familyMember) async {
    final response = await provider.receiveFamilyMember(familyMember);
    if (response == null) return null;
    debugPrint("response:$response");
    if (response.status.hasError) {
      return null;
    } else {
      return response.body;
    }
  }
}
