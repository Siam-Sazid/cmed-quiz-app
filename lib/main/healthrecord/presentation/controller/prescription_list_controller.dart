import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class PrescriptionListController extends IBaseController {
  var prescriptionList = [].obs;
  final IBaseRepository repository;

  PrescriptionListController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getPrescriptions();
  }

  getPrescriptions() {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveData(AllUrl.getPrescriptionListUrl(0, 0, 0)).then((value) {
      isLoading.value = false;
      prescriptionList.value = value;
      debugPrint(value);
    });
  }
}
