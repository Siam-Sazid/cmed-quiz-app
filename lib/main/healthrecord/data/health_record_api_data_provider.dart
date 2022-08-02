import 'dart:io';

import 'package:cmed_user_app_flutter/main/healthrecord/data/i_health_record_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:cmed_user_app_flutter/widget/ads/dto/cmed_add_dto.dart';
import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import '../../auth/login/domain/dto/user_dto.dart';

class HealthRecordDataProvider extends GetConnect
    implements IHealthRecordRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder =
        (list) => List<LoggedUserDTO>.from(list.map((x) => LoggedUserDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future receiveData(String param) {
    throw UnimplementedError();
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }


  @override
  Future<List<CmedAddDTO>> receiveCmedAdds(String path) async {
    var list = [
      CmedAddDTO(
          id: 0,
          title: 'How to store your health data?',
          image: 'assets/images/healthrecord/img_cmed_add_1.png',
          url: 'https://www.youtube.com/watch?v=NOjcNOJhsio'),
      CmedAddDTO(
          id: 1,
          title: 'How to store your health data?',
          image: 'assets/images/healthrecord/img_cmed_add_2.png',
          url: 'https://www.youtube.com/watch?v=NOjcNOJhsio'),
    ];

    return list;
  }
}
