import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class LabReportListController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  LabReportListController({required this.repository});

}