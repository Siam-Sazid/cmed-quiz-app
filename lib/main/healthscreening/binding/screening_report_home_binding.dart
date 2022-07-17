
import 'package:cmed_user_app_flutter/main/healthscreening/data/screening_report_home_provider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../data/screening_report_home_repository.dart';
import '../presentation/controller/screening_report_home_controller.dart';

class ScreeningReportHomeBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<IDataProvider>(() => ScreeningReportHomeProvider());
    Get.lazyPut<IBaseRepository>(() => ScreeningReportHomeRepository(Get.find()));
    Get.lazyPut<ScreeningReportHomeController>(() => ScreeningReportHomeController(repository: Get.find()), fenix: true);
  }
}