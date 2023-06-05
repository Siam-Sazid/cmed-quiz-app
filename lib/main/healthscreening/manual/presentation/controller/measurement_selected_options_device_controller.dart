import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class MeasurementSelectedOptionsDeviceController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  MeasurementSelectedOptionsDeviceController({required this.repository});
}
