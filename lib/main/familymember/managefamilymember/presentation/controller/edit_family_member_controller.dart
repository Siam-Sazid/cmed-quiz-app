import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';

class EditFamilyMemberController extends IBaseController {
  var isLoggedIn = false.obs;
  final IBaseRepository repository;

  EditFamilyMemberController({required this.repository});
}