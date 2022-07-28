import 'package:flutter_countdown_timer/countdown_timer_controller.dart';
import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class VerificationCodeController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  VerificationCodeController({required this.repository});



}