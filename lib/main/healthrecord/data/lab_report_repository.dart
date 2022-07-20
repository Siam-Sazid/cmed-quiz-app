import 'package:cmed_user_app_flutter/main/healthrecord/data/i_lab_report_base_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/data/i_lab_report_remote_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:flutter/cupertino.dart';

import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../../auth/login/domain/dto/user_dto.dart';

class LabReportRepository implements ILabReportBaseRepository {

  final ILabReportRemoteDataProvider provider;

  LabReportRepository(this.provider);

  @override
  Future<List<LabReportDTO>?> receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    print("response:$response");
    return response;
    // if (response.status.hasError) {
    //   return null;
    // } else {
    //   return response.body;
    // }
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
  Future receiveLabReportFile(String path) async {
    final response = await provider.receiveLabReportFile(path);
    if (response == null) return null;
    debugPrint("response:$response");
    if (response.status.hasError) {
      return null;
    } else {
      return response.body;
    }
  }
}