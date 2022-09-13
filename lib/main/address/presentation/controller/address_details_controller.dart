

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';
import '../../../profile/presentation/view/personal_profile_page.dart';
import '../../data/i_address_repository.dart';
import '../../domain/dto/address_dto.dart';

class AddressDetailsController extends IBaseController {
  final IAddressRepository repository;


  AddressDetailsController({required this.repository});

  dynamic argumentData = Get.arguments;
  var address = Address().obs;
 // Address? address;



  @override
  void onInit() {
    super.onInit();
    address.value= argumentData[KEY_ADDRESS] ?? Address();

  }
}