import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../../../healthrecord/data/screening_report_api_data_provider.dart';
import '../../../healthrecord/data/screening_report_repository.dart';
import '../../../profile/data/profile_repository.dart';
import '../presentation/controller/gmp_input_controller.dart';

class GmpInputBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportDataProvider());
    Get.put(ScreeningReportRepository(Get.find<ScreeningReportDataProvider>()));
    Get.put(GmpInputController(repository: Get.find<ScreeningReportRepository>(), profileRepository:  Get.find<ProfileRepository>()));
  }
}