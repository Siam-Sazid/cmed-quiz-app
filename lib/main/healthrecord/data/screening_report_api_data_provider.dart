import 'package:cmed_user_app_flutter/main/healthrecord/data/i_screening_report_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:get/get.dart';

import '../../../env/environment.dart';

class ScreeningReportDataProvider extends GetConnect
    implements IScreeningReportRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder = (list) =>
        List<MeasurementDTO>.from(list.map((x) => MeasurementDTO.fromJson(x)));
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
