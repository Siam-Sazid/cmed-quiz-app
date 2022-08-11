import 'dart:io';

import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_prescription_response_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get_connect/connect.dart';

class PrescriptionDataProvider extends IPrescriptionRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => GetPrescriptionResponseDTO.fromJson(data));
  }

  @override
  Future<Response<GetPrescriptionResponseDTO?>?> receiveData(
      String path) async {
    final Response<GetPrescriptionResponseDTO?>? response =
        await getDataWithAuthorization<GetPrescriptionResponseDTO?>(path);
    debugPrint("response:$response");
    return response;
  }

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future<Response<File?>> receivePrescriptionFile(String path) {
    return get<File?>(path);
  }
}
