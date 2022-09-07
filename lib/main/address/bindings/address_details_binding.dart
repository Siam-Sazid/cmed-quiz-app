import 'package:cmed_user_app_flutter/main/address/data/address_data_provider.dart';
import 'package:cmed_user_app_flutter/main/address/data/address_repository.dart';
import 'package:cmed_user_app_flutter/main/address/presentation/controller/address_details_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';

class AddressDetailsBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(AddressDataProvider());
    Get.put(AddressRepository(Get.find<AddressDataProvider>()));
    Get.put(AddressDetailsController(repository: Get.find<AddressRepository>()));
  }
}