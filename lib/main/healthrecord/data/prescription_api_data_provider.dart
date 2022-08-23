import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/get_prescription_response_dto.dart';
import 'package:get/get_connect/connect.dart';

import '../../../env/environment.dart';
import '../domain/dto/get_lab_report_base_64_response_dto.dart';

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
  Future<Response> receivePrescriptionFile(String path) async {
    var s = await get("https://cmed-core-staging.cmedhealth.com/api/v1/prescription/email/report/download?prescription_id=2014&access_token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhdWQiOlsib2F1dGgyLXJlc291cmNlIl0sInBob25lIjoiKzg4MDE3MjIwMDkwNzkiLCJ1c2VyX25hbWUiOiJjbWVkaW50ZXJuYWxhZ2VudDEiLCJzY29wZSI6WyJyZWFkIiwid3JpdGUiLCJ0cnVzdCJdLCJsYXN0X25hbWUiOm51bGwsImlkIjo5Mjk1OCwiZXhwIjoxNjYzODUxODcxLCJmaXJzdF9uYW1lIjoiQ01FRCBJbnRlcm5hbCBsdGQiLCJhdXRob3JpdGllcyI6WyJBQ0NFU1NfVVNFUl9SRVNPVVJDRVMiLCJBQ0NFU1NfQUdFTlRfQVBQIiwiTUVBU1VSRV9VU0VSX1ZJVEFMUyJdLCJqdGkiOiI4ZjQ5MjhmOS04ZjQ1LTQ4OGItYTc1Yy03N2MyMWRiMmM3ZjkiLCJjbGllbnRfaWQiOiJjbGllbnRfaWQiLCJ1c2VybmFtZSI6ImNtZWRpbnRlcm5hbGFnZW50MSJ9.hEIlwuSnFzQZdsVGgZW40NNZvTGBekMxB7FlbDAaUlw");
    return s;
  }
}
