import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../data/prescription_api_data_provider.dart';
import '../data/prescription_repository.dart';
import '../presentation/controller/prescription_details_controller.dart';

class ScreeningReportDetailsBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(PrescriptionDataProvider());
    Get.put(PrescriptionRepository(Get.find<PrescriptionDataProvider>()));
    Get.put(PrescriptionDetailsController(repository: Get.find<PrescriptionRepository>()));
  }
}
