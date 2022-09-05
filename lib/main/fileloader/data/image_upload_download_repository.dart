import 'package:cmed_user_app_flutter/main/fileloader/data/image_upload_download_data_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../base/base_repositroy.dart';


class ImageUploadDownloadRepository extends IBaseRepository {
  final ImageUploadDownloadDataProvider provider;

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

  Future<dynamic> uploadWithProgress(String param, data,{Function? progress}) async {
    final Response<dynamic>? response = await provider.uploadWithProgress(param, data,progress: progress);
    debugPrint("response: $response");
    return response?.body;
  }
}
