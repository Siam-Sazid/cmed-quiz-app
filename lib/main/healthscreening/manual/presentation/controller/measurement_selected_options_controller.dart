import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';


class MeasurementSelectedOptionsController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  MeasurementSelectedOptionsController({required this.repository});
}
