import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../base/base_repositroy.dart';
import '../../../data/api_data_provider.dart';
import '../../../data/data_provider.dart';

class ImageUploadDownloadRepository extends IBaseRepository {
  final IDataProvider provider;

  ImageUploadDownloadRepository(this.provider);

  @override
  Future receiveData(String param) {
    throw UnimplementedError();
  }

  @override
  Future<dynamic> sendData(String param, data) async {
    final Response<dynamic>? response = await provider.sendData(param, data);
    debugPrint("response: $response");
    return response?.body;
  }
}
