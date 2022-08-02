import 'package:cmed_user_app_flutter/main/healthrecord/data/i_health_record_base_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';

import '../../auth/login/domain/dto/user_dto.dart';
import 'i_health_record_remote_data_provider.dart';

class HealthRecordRepository implements IHealthRecordBaseRepository {
  final IHealthRecordRemoteDataProvider provider;

  HealthRecordRepository(this.provider);

  @override
  Future<List<LabReportDTO>?> receiveData(String param) async {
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
  Future<LoggedUserDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }

  @override
  Future receiveCmedAdds(String path) async {
    final response = await provider.receiveCmedAdds(path);
    if (response == null) return null;
    print("response:$response");
    return response;
    // if (response.status.hasError) {
    //   return null;
    // } else {
    //   return response.body;
    // }
  }
}
