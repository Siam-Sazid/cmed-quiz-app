import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class PrescriptionDetailsController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  PrescriptionDetailsController({required this.repository});

}