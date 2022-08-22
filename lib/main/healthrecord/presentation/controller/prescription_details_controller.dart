import 'package:cmed_user_app_flutter/api/all_url.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_base_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../domain/dto/prescription_dto.dart';

class PrescriptionDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;
  var prescription = PrescriptionDTO().obs;

  final IPrescriptionBaseRepository repository;

  PrescriptionDetailsController({required this.repository});

  @override
  void onInit() {
    prescription.value = argumentData[0][PRESCRIPTION];
    getPrescriptionFile(prescription.value.id);
    super.onInit();
  }

  void getPrescriptionFile(int? prescriptionId) {
    if (isLoading.isTrue || prescriptionId == null) return;
    isLoading.value = true;
    repository.receivePrescriptionFile(AllUrl.getPrescriptionFileUrl(prescriptionId)).then((value) {
      isLoading.value = false;
      debugPrint("request complete");
    });
  }
}
