import 'package:cmed_user_app_flutter/main/contact/presentation/controller/contact_cmed_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_binding.dart';
import '../data/contact_cmed_api_data_provider.dart';
import '../data/contact_cmed_repository.dart';

class ContactCMEDBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ContactCMEDDataProvider());
    Get.put(ContactCMEDRepository(Get.find<ContactCMEDDataProvider>()));
    Get.put(ContactCMEDController(repository: Get.find<ContactCMEDRepository>()));
  }
}
