import 'package:cmed_user_app_flutter/base/base_binding.dart';
import 'package:cmed_user_app_flutter/main/healthscreening/auto/presentation/controller/blood_glucose_device_connection_controller.dart';
import 'package:get/get.dart';

import '../../../../widget/ads/data/ads_repository.dart';
import '../../manual/data/screening_report_home_repository.dart';

class BloodGlucoseDeviceConnectingBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<BloodGlucoseDeviceConnectionController>(() =>
        BloodGlucoseDeviceConnectionController(
            repository: Get.find<ScreeningReportHomeRepository>(),
            adsRepository: Get.find<AdsRepository>()));
  }
}
