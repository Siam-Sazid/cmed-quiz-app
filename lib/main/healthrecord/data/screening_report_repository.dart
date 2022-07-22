import 'package:cmed_user_app_flutter/main/healthrecord/data/i_screening_report_remote_data_provider.dart';

import '../domain/dto/measurement_dto.dart';
import 'i_screening_report_base_repository.dart';

class ScreeningReportRepository implements IScreeningReportBaseRepository {

  final IScreeningReportRemoteDataProvider provider;

  ScreeningReportRepository(this.provider);

  @override
  Future<List<MeasurementDTO>?> receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    print("response:$response");
    return response;
    // if (response.status.hasError) {
    //   return null;
    // } else {
    //   return response.body;
    // }
  }

  @override
  Future<MeasurementDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }
}
