

import 'package:get/get.dart';

import '../../../base/base_binding.dart';
import '../data/health_record_api_data_provider.dart';
import '../data/health_record_repository.dart';
import '../presentation/controller/health_record_home_controller.dart';

class HealthRecordHomeBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(HealthRecordDataProvider());
    Get.put(HealthRecordRepository(Get.find<HealthRecordDataProvider>()));
    Get.put(HealthRecordController(repository: Get.find<HealthRecordRepository>()));
  }
}