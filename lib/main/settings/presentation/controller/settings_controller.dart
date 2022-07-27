import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class SettingsController extends IBaseController {
  var settingsItemList = [].obs;
  final IBaseRepository repository;

  SettingsController({required this.repository});

  @override
  void onInit() {
    super.onInit();
  }
}
