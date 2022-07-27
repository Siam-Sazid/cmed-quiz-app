import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../data/faq_api_data_provider.dart';
import '../data/faq_repository.dart';
import '../presentation/controller/faq_list_controller.dart';

class FaqListBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(FaqDataProvider());
    Get.put(FaqRepository(Get.find<FaqDataProvider>()));
    Get.put(FaqListController(
        repository: Get.find<FaqRepository>()));
  }
}
