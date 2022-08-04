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
      PrescriptionDTO( 0, 'Yeassear Soumo', DateTime.now().millisecondsSinceEpoch),
      PrescriptionDTO(1, 'Mushfiqur Rahman', DateTime.now().millisecondsSinceEpoch)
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
