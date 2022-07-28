import 'dart:io';

import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import 'i_settings_remote_data_provider.dart';

class SettingsDataProvider extends GetConnect
    implements ISettingsRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    // httpClient.defaultDecoder = (list) => List<SettingsDTO>.from(list.map((x) => SettingsDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future receiveData(String param) async {
    return UnimplementedError();
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future<Response<File?>> receiveSettingsFile(String path) {
    return get<File?>(path);
  }
}
