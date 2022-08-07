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
      MeasurementDTO(0, 1, {'value1':'65','value2':'168'}, 0, 0),
    ];
    return measurements;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }
}
