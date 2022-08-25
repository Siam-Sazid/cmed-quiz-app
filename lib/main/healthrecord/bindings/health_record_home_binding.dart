

import 'package:cmed_user_app_flutter/widget/ads/data/ads_api_data_provider.dart';
import 'package:cmed_user_app_flutter/widget/ads/data/ads_repository.dart';
import 'package:get/get.dart';
import '../../../base/base_binding.dart';
import '../presentation/controller/health_record_home_controller.dart';

class HealthRecordHomeBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(AdsDataProvider());
    Get.put(AdsRepository(Get.find<AdsDataProvider>()));
    Get.put(HealthRecordController(repository: Get.find<AdsRepository>()));
  }
}