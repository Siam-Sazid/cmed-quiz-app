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
      MeasurementDTO(0, "TEMP", "Temperature", "Normal", DateTime.now().millisecondsSinceEpoch, "99.0", "C"),
      MeasurementDTO(1, "BMI", "Body Mass Index", "Normal", DateTime.now().millisecondsSinceEpoch, "23.0", null),
      MeasurementDTO(2, "BP", "Blood Pressure", "Normal", DateTime.now().millisecondsSinceEpoch, "120/80", "mmHg"),
      MeasurementDTO(3, "SPO2", "Oxygen Saturation", "Normal", DateTime.now().millisecondsSinceEpoch, "99", "%"),
    ];
    return measurements;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }
}
