import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../api/all_url.dart';
import '../../../../api/api_constant.dart';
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
    repository
        .receiveData(AllUrl.getPrescriptionListUrl(
            loggedUserDTO?.loggedUserProfile?.userId ?? 0,
            ApiConstant.DEFAULT_PAGE_NUMBER,
            ApiConstant.PAGE_SIZE))
        .then((value) {
      debugPrint("value:$value");
      isLoading.value = false;
      if (value != null) {
        prescriptionList.value = value;
      }
    });
  }
}
