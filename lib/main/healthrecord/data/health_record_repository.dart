import 'package:cmed_user_app_flutter/main/healthrecord/data/i_health_record_base_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/get_lab_report_response_dto.dart';
import 'i_health_record_remote_data_provider.dart';

class HealthRecordRepository implements IHealthRecordBaseRepository {
  final IHealthRecordRemoteDataProvider provider;

  HealthRecordRepository(this.provider);

  @override
  Future<List<LabReportDTO>?> receiveData(String param) async {
    try {
      Response<GetLabReportResponseDTO?>? response =
      await provider.receiveData(param);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response.body?.data;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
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
