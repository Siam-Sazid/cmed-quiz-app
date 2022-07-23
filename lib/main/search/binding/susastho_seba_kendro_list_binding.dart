import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../data/search_api_data_provider.dart';
import '../data/search_repository.dart';
import '../presentation/controller/susastho_seba_kendro_list_controller.dart';

class SearchListBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(SearchDataProvider());
    Get.put(SearchRepository(Get.find<SearchDataProvider>()));
    Get.put(SearchListController(
        repository: Get.find<SearchRepository>()));
  }
}