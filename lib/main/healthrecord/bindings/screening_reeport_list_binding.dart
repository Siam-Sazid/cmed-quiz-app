import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../base/base_binding.dart';
import '../../fileloader/data/image_upload_download_data_provider.dart';
import '../../fileloader/data/image_upload_download_repository.dart';
import '../data/screening_report_api_data_provider.dart';
import '../data/screening_report_repository.dart';
import '../presentation/controller/screening_reoprt_list_controller.dart';

class ScreeningReportListBinding extends BaseBinding {
  @override
  void dependencies() {
    Get.put(ScreeningReportDataProvider());
    Get.put(ScreeningReportRepository(Get.find<ScreeningReportDataProvider>()));

    Get.put(ImageUploadDownloadDataProvider());
    Get.put(ImageUploadDownloadRepository(Get.find<ImageUploadDownloadDataProvider>()));

   // Get.put(ScreeningReportListController(repository: Get.find<ScreeningReportRepository>(),uploadDownloadRepository: Get.find<ImageUploadDownloadRepository>()));
  }
}
