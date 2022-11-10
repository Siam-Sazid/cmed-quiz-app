import 'package:cmed_user_app_flutter/main/healthrecord/data/screening_report_repository.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/controller/screening_report_details_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../data/screening_report_api_data_provider.dart';
import '../presentation/controller/screening_report_ecg_details_controller.dart';

class ScreeningReportECGDetailsBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportDataProvider());
    Get.put(ScreeningReportRepository(Get.find<ScreeningReportDataProvider>()));
    Get.put(ScreeningReportECGDetailsController(repository: Get.find<ScreeningReportRepository>()));
  }
}
