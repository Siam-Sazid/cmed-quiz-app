
import 'package:cmed_user_app_flutter/main/familymember/domain/dto/family_member_dto.dart';
import 'package:get/get_connect/http/src/response/response.dart';
import '../domain/dto/get_family_member_response_dto.dart';
import 'i_family_member_remote_data_provider.dart';

class FamilyMemberDataProvider extends IFamilyMemberRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  GetFamilyMemberResponseDTO.fromJson(data));
  }

  @override
  Future addFamilyMember(FamilyMember familyMember) {
    // TODO: implement addFamilyMember
    throw UnimplementedError();
  }

  @override
  Future<Response<GetFamilyMemberResponseDTO?>?> receiveData(String path) async {
    initDecoder((data) =>  GetFamilyMemberResponseDTO.fromJson(data));
    final Response<GetFamilyMemberResponseDTO?>? response = await getDataWithAuthorization<GetFamilyMemberResponseDTO?>(path);
    return response;
  }

  @override
  Future sendData(data, String param) {
    // TODO: implement sendData
    throw UnimplementedError();
  }

  @override
  Future updateFamilyMember(FamilyMember familyMember) {
    // TODO: implement updateFamilyMember
    throw UnimplementedError();
  }


}
