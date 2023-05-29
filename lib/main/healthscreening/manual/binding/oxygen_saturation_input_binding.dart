import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../../../healthrecord/data/screening_report_api_data_provider.dart';
import '../../../healthrecord/data/screening_report_repository.dart';
import '../presentation/controller/oxygen_saturation_controller.dart';

class OxygenSaturationInputBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportDataProvider());
    Get.put(ScreeningReportRepository(Get.find<ScreeningReportDataProvider>()));
    Get.put(OxygenSaturationController(
        repository: Get.find<ScreeningReportRepository>()));
  }
}
