import 'package:cmed_user_app_flutter/main/healthrecord/data/lab_report_api_data_provider.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../base/base_binding.dart';
import '../../fileloader/data/image_upload_download_data_provider.dart';
import '../../fileloader/data/image_upload_download_repository.dart';
import '../data/lab_report_repository.dart';
import '../presentation/controller/lab_report_list_controller.dart';

class LabReportListBinding extends BaseBinding {
  @override
  void dependencies() {
    //Get.put(LabReportDataProvider());
   // Get.put(LabReportRepository(Get.find<LabReportDataProvider>()));

    Get.put(ImageUploadDownloadDataProvider());
    Get.put(ImageUploadDownloadRepository(Get.find<ImageUploadDownloadDataProvider>()));

   // Get.put(LabReportListController(repository: Get.find<LabReportRepository>(),uploadDownloadRepository: Get.find<ImageUploadDownloadRepository>()));
  }
}
