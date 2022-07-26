import 'package:cmed_user_app_flutter/main/home/domain/dto/doctor_info_dto.dart';
import 'package:flutter/cupertino.dart';

import '../../auth/login/domain/dto/user_dto.dart';
import 'i_doctor_info_base_repository.dart';
import 'i_doctor_info_remote_data_provider.dart';

class DoctorInfoRepository implements IDoctorInfoBaseRepository {
  final IDoctorInfoRemoteDataProvider provider;

  DoctorInfoRepository(this.provider);

  @override
  Future<List<DoctorInfoDTO>?> receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    print("response:$response");
    return response;
  }

  @override
  Future<UserDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }

  @override
  Future receiveDoctorInfo(DoctorInfoDTO doctorInfoDTO) async {
    final response = await provider.receiveDoctorInfo(doctorInfoDTO);
    if (response == null) return null;
    debugPrint("response:$response");
    if (response.status.hasError) {
      return null;
    } else {
      return response.body;
    }
  }
}
