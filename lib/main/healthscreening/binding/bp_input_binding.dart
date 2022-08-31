import 'package:cmed_user_app_flutter/main/healthscreening/presentation/controller/bp_input_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../../healthrecord/data/screening_report_api_data_provider.dart';
import '../../healthrecord/data/screening_report_repository.dart';

class BpInputBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportDataProvider());
    Get.put(ScreeningReportRepository(Get.find<ScreeningReportDataProvider>()));
    Get.put(BpInputController(repository: Get.find<ScreeningReportRepository>()));
  }
}
