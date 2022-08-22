import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_prescription_response_dto.dart';
import 'package:get/get_connect/connect.dart';

class PrescriptionDataProvider extends IPrescriptionRemoteDataProvider {
  @override
  void onInit() {
    super.onInit();
    initDecoder((data) => GetPrescriptionResponseDTO.fromJson(data));
  }

  @override
  Future<Response<GetPrescriptionResponseDTO?>?> receiveData(String path) =>
      getDataWithAuthorization<GetPrescriptionResponseDTO?>(path);

  @override
  Future sendData(data, String param) {
    throw UnimplementedError();
  }

  @override
  Future<Response?> receivePrescriptionFile(String path) async {
    var s = await getDataWithAuthorization<Response?>(path);
    return s;
  }
}
