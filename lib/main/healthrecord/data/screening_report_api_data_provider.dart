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
      MeasurementDTO(0, 1, {'value1':'65','value2':'168'}, 0, 0),
    ];
    return measurements;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }
}
