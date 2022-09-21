import 'package:cmed_user_app_flutter/main/healthrecord/data/i_screening_report_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:get/get.dart';

import '../../../env/environment.dart';
import '../domain/dto/get_measurement_response_dto.dart';

class ScreeningReportDataProvider extends IScreeningReportRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => GetMeasurementResponseDTO.fromJson(data));
  }

  @override
  Future<Response<GetMeasurementResponseDTO?>?> receiveData(String path) =>
      getDataWithAuthorization<GetMeasurementResponseDTO?>(path);


  @override
  Future<Response<MeasurementDTO?>?> sendData( String param, data) {
    initDecoder((data) => MeasurementDTO.fromJson(data));
    return postDataWithAuthorization<MeasurementDTO>(param, data);
  }
}
