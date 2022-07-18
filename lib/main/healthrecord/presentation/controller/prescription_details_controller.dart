import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class PrescriptionDetailsController extends IBaseController {

  dynamic argumentData = Get.arguments;

  var prescriptionId = ''.obs;
  final IBaseRepository repository;

  PrescriptionDetailsController({required this.repository});

  @override
  void onInit() {
    prescriptionId.value = argumentData[0]['prescriptionId'].toString();
    print(prescriptionId.value);
    super.onInit();
  }

}