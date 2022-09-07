import 'package:cmed_user_app_flutter/main/healthrecord/data/i_my_health_base_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:flutter/material.dart';

import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../../auth/login/domain/dto/user_dto.dart';

class MyHealthRepository implements IMyHealthBaseRepository {

  final IDataProvider provider;

  MyHealthRepository(this.provider);

  @override
  Future<List<MeasurementDTO>?> receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    debugPrint("response:$response");
    return response;
    // if (response.status.hasError) {
    //   return null;
    // } else {
    //   return response.body;
    // }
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
