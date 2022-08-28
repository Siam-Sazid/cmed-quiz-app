import 'package:cmed_user_app_flutter/data/local_data_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../familymember/domain/dto/get_family_member_response_dto.dart';


class HomeDataProvider extends ILocalDataProvider{

  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  GetFamilyMemberResponseDTO.fromJson(data));
  }


  @override
  Future<Response<GetFamilyMemberResponseDTO?>?> receiveData(String path) async {
    final Response<GetFamilyMemberResponseDTO?>? response = await getDataWithAuthorization<GetFamilyMemberResponseDTO?>(path);
    debugPrint("response:$response");
    return response;
  }

  @override
  Future sendData( String param,data) {
    throw UnimplementedError();
  }
}