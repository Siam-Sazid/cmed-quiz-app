import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/lab_report_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../base/base_repositroy.dart';
import '../../../widget/ads/data/i_ads_data_provider.dart';
import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/get_lab_report_response_dto.dart';

class HealthRecordRepository implements IBaseRepository {
  final IAdsRemoteDataProvider provider;

  HealthRecordRepository(this.provider);

  @override
  Future<List<LabReportDTO>?> receiveData(String param) async {
    try {
      Response<GetLabReportResponseDTO?>? response =
      await provider.receiveData(param);
      if (response == null) return null;
      if (response.status.hasError) {
        return null;
      } else {
        return response.body?.data;
      }
    } catch (e) {
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<LoggedUserDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }

}
