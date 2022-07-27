import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../data/settings_api_data_provider.dart';
import '../data/settings_repository.dart';
import '../presentation/controller/settings_controller.dart';

class SettingsBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(SettingsDataProvider());
    Get.put(SettingsRepository(Get.find<SettingsDataProvider>()));
    Get.put(SettingsController(repository: Get.find<SettingsRepository>()));
  }
}
