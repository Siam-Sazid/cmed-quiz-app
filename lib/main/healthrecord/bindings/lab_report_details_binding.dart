import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../data/lab_report_api_data_provider.dart';
import '../data/lab_report_repository.dart';
import '../presentation/controller/lab_report_details_controller.dart';

class LabReportDetailsBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<IDataProvider>(() => LabReportDataProvider());
    Get.lazyPut<IBaseRepository>(() => LabReportRepository(Get.find()));
    Get.lazyPut<LabReportDetailsController>(() => LabReportDetailsController(repository: Get.find()), fenix: true);
  }
}