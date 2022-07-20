import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../api/all_url.dart';
import '../../../../base/base_controller.dart';
import '../../data/i_lab_report_base_repository.dart';

class LabReportDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  final ILabReportBaseRepository repository;

  LabReportDetailsController({required this.repository});

  @override
  void onInit() {
    var labReportId = argumentData[0]['labReportId'];
    getPrescriptionFile(labReportId);
    print(labReportId);
    super.onInit();
  }

  void getPrescriptionFile(int labReportId) {
    if (isLoading.isTrue) return;
    isLoading.value = true;
    repository.receiveLabReportFile(AllUrl.getLabReportFileUrl(labReportId)).then((value) {
      isLoading.value = false;
      debugPrint("request complete");
    });
  }
}
