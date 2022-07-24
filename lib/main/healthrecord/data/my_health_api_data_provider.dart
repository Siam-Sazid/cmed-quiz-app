import 'dart:io';

import 'package:cmed_user_app_flutter/data/api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/data/i_lab_report_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/measurement_dto.dart';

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
