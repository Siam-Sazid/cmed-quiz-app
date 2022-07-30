
import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class AddFamilyMemberController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  AddFamilyMemberController({required this.repository});
}