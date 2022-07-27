import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class ForgotPasswordController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  ForgotPasswordController({required this.repository});

}