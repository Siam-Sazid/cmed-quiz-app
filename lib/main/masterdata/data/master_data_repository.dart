import 'package:cmed_user_app_flutter/main/masterdata/data/master_data_provider.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:cmed_user_app_flutter/main/masterdata/utils/master_data_constant.dart';
import 'package:get/get.dart';

import '../../../base/base_repositroy.dart';

class MasterDataRepository extends IBaseRepository {
  final MasterDataProvider provider;
  MasterDataRepository(this.provider);

  @override
  Future<List<MasterDataDTO>?> receiveData(String param) async {
    try {
      Response<List<MasterDataDTO>?>? response = await provider.receiveData(param);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response.body;
      }
    } catch (e) {
      return null;
    }
  }

  @override
  Future sendData(String param, data) {
    throw UnimplementedError();
  }
}
