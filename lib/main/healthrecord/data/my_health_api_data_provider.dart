import 'dart:io';

import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/measurement_dto.dart';

class MyHealthDataProvider extends IRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) =>  List<LoggedUserDTO>.from(data.map((x) => LoggedUserDTO.fromJson(x))));
  }

  @override
  Future<List<MeasurementDTO>> receiveData(String param) async {
    var measurements = [
      MeasurementDTO(),
    ];
    return measurements;
  }

  @override
  Future sendData( String param,data) {
    throw UnimplementedError();
  }
}
