import 'package:get/get.dart';
import '../../../../base/base_controller.dart';
import '../../../../base/base_repositroy.dart';

class MyHealthController extends IBaseController {
  var prescriptionList = [].obs;
  final IBaseRepository repository;

  MyHealthController({required this.repository});

  @override
  void onInit() {
    super.onInit();
  }
}