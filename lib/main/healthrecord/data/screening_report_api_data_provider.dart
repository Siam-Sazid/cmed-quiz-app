import 'dart:convert';

import 'package:cmed_user_app_flutter/main/healthrecord/data/i_screening_report_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../domain/dto/get_measurement_response_dto.dart';

class ScreeningReportDataProvider extends IScreeningReportRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => GetMeasurementResponseDTO.fromJson(data));
  }

  @override
  Future<Response<GetMeasurementResponseDTO?>?> receiveData(String path) async {
    var response = await getDataWithAuthorization<GetMeasurementResponseDTO?>(path);
    return response;
  }


  @override
  Future<Response<MeasurementDTO?>?> sendData( String param, data) async {
    initDecoder((data) => MeasurementDTO.fromJson(data));
    var response = await postDataWithAuthorization<MeasurementDTO>(param, data);
    return  response;
  }
}
