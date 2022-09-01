import 'package:get/get.dart';

import '../../../base/base_binding.dart';
import '../data/my_health_api_data_provider.dart';
import '../data/my_health_repository.dart';
import '../data/screening_report_api_data_provider.dart';
import '../data/screening_report_repository.dart';
import '../presentation/controller/my_health_controller.dart';

class MyHealthBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportDataProvider());
    Get.put(MyHealthDataProvider());

    Get.put(ScreeningReportRepository(Get.find<ScreeningReportDataProvider>()));
    Get.put(MyHealthRepository(Get.find<MyHealthDataProvider>()));

    Get.put(MyHealthController(myHealthRepository: Get.find<MyHealthRepository>(), screeningReportRepository: Get.find<ScreeningReportRepository>()));
  }
}
