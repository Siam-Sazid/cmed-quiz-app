import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../auth/login/domain/dto/user_dto.dart';
import '../domain/dto/get_prescription_response_dto.dart';
import 'i_prescription_base_repository.dart';
import 'i_prescription_remote_data_provider.dart';

class PrescriptionRepository implements IPrescriptionBaseRepository {
  final IPrescriptionRemoteDataProvider provider;

  PrescriptionRepository(this.provider);

  @override
  Future<List<PrescriptionDTO>?> receiveData(String param) async {
    try {
      Response<GetPrescriptionResponseDTO?>? response =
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

  @override
  Future receivePrescriptionFile(String param) async {try {
      Response? response =
      await provider.receivePrescriptionFile(param);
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
}
