import 'package:cmed_user_app_flutter/main/healthrecord/data/i_screening_report_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_measurement_response_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../domain/dto/measurement_dto.dart';
import 'i_screening_report_base_repository.dart';

class ScreeningReportRepository implements IScreeningReportBaseRepository {
  final IScreeningReportRemoteDataProvider provider;

  ScreeningReportRepository(this.provider);

  @override
  Future<List<MeasurementDTO>?> receiveData(String param) async {
    try {
      Response<GetMeasurementResponseDTO?>? response =
          await provider.receiveData(param);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response.body?.content;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<MeasurementDTO?> sendData(String param, dynamic data) async {
    try {
      Response<MeasurementDTO?>? response =
          await provider.sendData(param, data);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response.body;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }
}
