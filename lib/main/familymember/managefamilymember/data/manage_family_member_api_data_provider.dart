
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:cmed_user_app_flutter/main/search/domain/dto/search_dto.dart';
import 'package:get/get_connect/connect.dart';

import '../../../../env/environment.dart';
import 'i_manage_family_member_remote_data_provider.dart';

class ManageFamilyMemberDataProvider extends GetConnect
    implements IManageFamilyMemberRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder = (list) => List<SearchDTO>.from(
        list.map((x) => SearchDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<List<FamilyMember>> receiveData(String param) async {
    var familyMember = [
      FamilyMember(name: 'Samira Hoque',contactNumber: '01911987777',age: 'Age: 43',relation: 'Self'),
      FamilyMember(name: 'Khaleda Akter',contactNumber: '0191198786',age: 'Age: 23',relation: 'Sister'),
      FamilyMember(name: 'Kulsum Akter',contactNumber: '0191198332',age: 'Age: 2',relation: 'Sister'),

    ];
    return familyMember;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future receiveFamilyMember(List<FamilyMember> familyMember) {
    throw UnimplementedError();
  }

}
