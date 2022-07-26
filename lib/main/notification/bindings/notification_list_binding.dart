import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../data/notification_api_data_provider.dart';
import '../data/notification_repository.dart';
import '../presentation/controller/notification_list_controller.dart';

class NotificationListBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(NotificationDataProvider());
    Get.put(NotificationRepository(Get.find<NotificationDataProvider>()));
    Get.put(NotificationListController(
        repository: Get.find<NotificationRepository>()));
  }
}
