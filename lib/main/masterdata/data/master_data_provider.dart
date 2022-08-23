import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:get/get.dart';

class MasterDataProvider extends IRemoteDataProvider{
  @override
  void onInit() {
    super.onInit();
    initDecoder ((list) =>  List<MasterDataDTO>.from(list.map((x) => MasterDataDTO.fromJson(x))));
  }
  @override
  Future<Response<List<MasterDataDTO>?>?> receiveData(String path) async {
    final Response<List<MasterDataDTO>?>? response = await getDataWithAuthorization<List<MasterDataDTO>?>(path);
    return response;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

}