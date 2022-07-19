import 'dart:io';

import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';

class PrescriptionDataProvider extends GetConnect
    implements IPrescriptionRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    httpClient.defaultDecoder = (list) => List<PrescriptionDTO>.from(
        list.map((x) => PrescriptionDTO.fromJson(x)));
    httpClient.timeout = const Duration(seconds: 20);
    httpClient.baseUrl = Environment.environment?.baseUrl;
  }

  @override
  Future<List<PrescriptionDTO>> receiveData(String param) async {
    var prescriptions = [
      PrescriptionDTO(
          id: 0,
          patientName: 'Yeassear Soumo',
          prescribeDate: DateTime.now().millisecondsSinceEpoch),
      PrescriptionDTO(
          id: 1,
          patientName: 'Mushfiqur Rahman',
          prescribeDate: DateTime.now().millisecondsSinceEpoch)
    ];
    return prescriptions;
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
