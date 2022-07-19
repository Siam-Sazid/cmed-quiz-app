
import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class OxygenSaturationController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  OxygenSaturationController({required this.repository});
}