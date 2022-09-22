import 'package:cmed_user_app_flutter/main/telemedicine/data/telemedicine_data_provider.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/data/telemedicine_repository.dart';
import 'package:get/get.dart';
import '../../../base/base_binding.dart';
import '../../address/data/address_data_provider.dart';
import '../../address/data/address_repository.dart';
import '../presentation/controller/search_list_controller.dart';

class SearchListBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(TelemedicineDataProvider());
    Get.put(TelemedicineRepository(Get.find<TelemedicineDataProvider>()));

    Get.put(AddressDataProvider());
    Get.put(AddressRepository(Get.find<AddressDataProvider>()));

    Get.put(SearchListController(repository: Get.find<TelemedicineRepository>(),addressRepository:  Get.find<AddressRepository>()));
  }
}