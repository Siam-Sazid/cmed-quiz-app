import 'dart:io';

import 'package:cmed_user_app_flutter/main/healthrecord/data/i_lab_report_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import '../../auth/login/domain/dto/user_dto.dart';

class LabReportDataProvider extends GetConnect
    implements ILabReportRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder =
        (list) => List<LoggedUserDTO>.from(list.map((x) => LoggedUserDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<List<LabReportDTO>> receiveData(String param) async {
    var labReports = [
      LabReportDTO("name", 0, 0, "ierajh-uuid-djhf", 0, 0, "facilityName", 0, "", "", 0, 0, "", "", "", 0, ""),
    ];
    return labReports;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future receiveLabReportFile(String path) {
    return get<File?>(path);
  }
}
