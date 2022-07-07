import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../data/prescription_api_data_provider.dart';
import '../data/prescription_repository.dart';
import '../presentation/controller/prescription_details_controller.dart';

class PrescriptionDetailsBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.lazyPut<IDataProvider>(() => PrescriptionDataProvider());
    Get.lazyPut<IBaseRepository>(() => PrescriptionRepository(Get.find()));
    Get.lazyPut<PrescriptionDetailsController>(() => PrescriptionDetailsController(repository: Get.find()),fenix: true);
  }

}