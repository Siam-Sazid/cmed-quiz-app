import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class ChangedPasswordController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  ChangedPasswordController({required this.repository});

}