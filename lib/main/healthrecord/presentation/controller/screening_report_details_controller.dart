import 'package:get/get.dart';

import '../../../../base/base_controller.dart';
import '../../data/i_screening_report_base_repository.dart';

class ScreeningReportDetailsController extends IBaseController {
  dynamic argumentData = Get.arguments;

  final IScreeningReportBaseRepository repository;

  ScreeningReportDetailsController({required this.repository});

  @override
  void onInit() {
    var screeningReport = argumentData[0]['screeningReport'];
    print(screeningReport);
    super.onInit();
  }
}
