import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class PaymentController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  PaymentController({required this.repository});
}