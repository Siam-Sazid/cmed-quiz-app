import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class ChildConsultantsHomeController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  ChildConsultantsHomeController({required this.repository});
}