import 'dart:io';

import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/data/i_lab_report_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import '../../auth/login/domain/dto/user_dto.dart';

class MyHealthDataProvider extends GetConnect
    implements IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder =
        (list) => List<UserDTO>.from(list.map((x) => UserDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future receiveData(String param) async {
    return null;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }
}
