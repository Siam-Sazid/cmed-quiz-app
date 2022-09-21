
import 'package:cmed_user_app_flutter/main/healthscreening/data/screening_report_home_provider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../../../widget/ads/data/ads_api_data_provider.dart';
import '../../../widget/ads/data/ads_repository.dart';
import '../data/screening_report_home_repository.dart';
import '../presentation/controller/screening_report_home_controller.dart';

class ScreeningReportHomeBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportHomeProvider());
    Get.put(ScreeningReportHomeRepository(Get.find<ScreeningReportHomeProvider>()));

    Get.put(AdsDataProvider());
    Get.put(AdsRepository(Get.find<AdsDataProvider>()));

    Get.lazyPut<ScreeningReportHomeController>(() => ScreeningReportHomeController(repository: Get.find<ScreeningReportHomeRepository>(),  adsRepository: Get.find<AdsRepository>()));
  }
}