import 'package:cmed_user_app_flutter/base/base_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/bp_device_connection_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../widget/ads/data/ads_repository.dart';
import '../../../healthrecord/data/screening_report_api_data_provider.dart';
import '../../../healthrecord/data/screening_report_repository.dart';
import '../../manual/data/screening_report_home_repository.dart';
import '../presentation/controller/blood_glucose_device_connection_controller.dart';

class BloodGlucoseDeviceConnectionBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportDataProvider());
    Get.put(ScreeningReportRepository(Get.find<ScreeningReportDataProvider>()));
    Get.put(BloodGlucoseDeviceConnectionController(
        repository: Get.find<ScreeningReportRepository>()));
  }
}
