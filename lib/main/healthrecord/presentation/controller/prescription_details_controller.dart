import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/api/base_url.dart';
import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_base_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../prefkey/pref_key.dart';
import '../../domain/dto/prescription_dto.dart';

class PrescriptionDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;
  var prescriptionLink = "".obs;

  final IPrescriptionBaseRepository repository;

  PrescriptionDetailsController({required this.repository});

  @override
  void onInit() {
    prescriptionLink.value = getPrescriptionLink((argumentData[0][PRESCRIPTION] as PrescriptionDTO).id);
    super.onInit();
  }

  String getPrescriptionLink(int? prescriptionId) {
    return "${Environment.environment?.baseUrl}${AllUrl.getPrescriptionFileUrl(prescriptionId, getStorage.read(PrefKey.keyAccessToken))}";
  }
}
