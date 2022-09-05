
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../../data/api_data_provider.dart';

class ImageUploadDownloadDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>data);
  }

  @override
  Future receiveData(String path) {
    throw UnimplementedError();
  }

  @override
  Future<Response<dynamic>?> sendData(String path, body) async {
    initDecoder((data) =>  data);
    // final form = FormData({
    //   'file':MultipartFile(File('/Users/raj/Library/Developer/CoreSimulator/Devices/E92E0FD4-2AA5-4BC4-B664-A48470E04D20/data/Containers/Data/Application/11C68ABB-B3F4-479D-8918-1FF765163DC2/tmp/image_picker_DCF9179B-C81A-4C87-86F6-5A5E1A686247-19218-000029CAA884AC49.jpg',),filename: 'test.jpg')
    // });

    final Response<dynamic>? response = await postMultipartData(path,body );
    debugPrint("response: $response");
  return response;
  }

  Future<Response<dynamic>?> uploadWithProgress(String path, body,{Function? progress}) async {
    initDecoder((data) =>  data);
    final Response<dynamic>? response = await postMultipartData(path,body,progress: progress );
    debugPrint("response: $response");
    return response;
  }

}