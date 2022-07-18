import 'package:cmed_user_app_flutter/main/healthrecord/data/prescription_api_data_provider.dart';
import 'package:cmed_user_app_flutter/main/healthrecord/presentation/controller/prescription_list_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../data/prescription_repository.dart';

class PrescriptionListBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(PrescriptionDataProvider());
    Get.put(PrescriptionRepository(Get.find<PrescriptionDataProvider>()));
    Get.put(PrescriptionListController(
        repository: Get.find<PrescriptionRepository>()));
  }
}
