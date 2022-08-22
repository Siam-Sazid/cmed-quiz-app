import 'dart:io';

import 'package:cmed_user_app_flutter/main/healthrecord/data/i_lab_report_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_lab_report_response_dto.dart';
import 'package:get/get_connect/connect.dart';

class LabReportDataProvider extends ILabReportRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => GetLabReportResponseDTO.fromJson(data));
  }

  @override
  Future<Response<GetLabReportResponseDTO?>?> receiveData(String path) =>
      getDataWithAuthorization<GetLabReportResponseDTO?>(path);

  @override
  Future sendData( String param,data ) {
    throw UnimplementedError();
  }

  @override
  Future receiveLabReportFile(String path) {
    return get<File?>(path);
  }
}
