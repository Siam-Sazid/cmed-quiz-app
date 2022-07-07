import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class LabReportDetailsController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  LabReportDetailsController({required this.repository});
}
