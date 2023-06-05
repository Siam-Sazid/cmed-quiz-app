import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


import '../../../../base/base_binding.dart';
import '../../../healthrecord/data/screening_report_api_data_provider.dart';
import '../../../healthrecord/data/screening_report_repository.dart';
import '../presentation/controller/blood_glucose_auto_select_time_period_controller.dart';

class BloodGlucoseAutoSelectTimePeriodBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportDataProvider());
    Get.put(ScreeningReportRepository(Get.find<ScreeningReportDataProvider>()));
    Get.put(BloodGlucoseAutoSelectTimePeriodController(
        repository: Get.find<ScreeningReportRepository>()));
  }
}