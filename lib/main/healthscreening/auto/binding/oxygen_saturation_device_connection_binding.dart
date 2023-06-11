import 'package:cmed_user_app_flutter/base/base_binding.dart';
import 'package:get/get.dart';

import '../../../healthrecord/data/screening_report_api_data_provider.dart';
import '../../../healthrecord/data/screening_report_repository.dart';
import '../presentation/controller/oxygen_saturation_device_connection_controller.dart';

class OxygenSaturationDeviceConnectionBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportDataProvider());
    Get.put(ScreeningReportRepository(Get.find<ScreeningReportDataProvider>()));
    Get.put(OxygenSaturationDeviceConnectionController(
        repository: Get.find<ScreeningReportRepository>()));
  }
}
