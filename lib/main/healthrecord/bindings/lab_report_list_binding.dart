import 'package:cmed_user_app_flutter/main/healthrecord/data/lab_report_api_data_provider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../data/lab_report_repository.dart';
import '../presentation/controller/lab_report_list_controller.dart';

class LabReportListBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<IDataProvider>(() => LabReportDataProvider());
    Get.lazyPut<IBaseRepository>(() => LabReportRepository(Get.find()));
    Get.lazyPut<LabReportListController>(() => LabReportListController(repository: Get.find()),fenix: true);
  }

}