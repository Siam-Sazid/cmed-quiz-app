// import 'package:cmed_user_app_flutter/main/healthrecord/data/prescription_api_data_provider.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/presentation/controller/prescription_list_controller.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import '../../../base/base_binding.dart';
// import '../../fileloader/data/image_upload_download_data_provider.dart';
// import '../../fileloader/data/image_upload_download_repository.dart';
// import '../data/lab_report_api_data_provider.dart';
// import '../data/prescription_repository.dart';
//
// class PrescriptionListBinding extends BaseBinding {
//   @override
//   void dependencies() {
//     Get.put(PrescriptionDataProvider());
//     Get.put(LabReportDataProvider());
//     Get.put(PrescriptionRepository(Get.find<PrescriptionDataProvider>(),Get.find<LabReportDataProvider>()));
//
//     Get.put(ImageUploadDownloadDataProvider());
//     Get.put(ImageUploadDownloadRepository(Get.find<ImageUploadDownloadDataProvider>()));
//
//     Get.put(PrescriptionListController(repository: Get.find<PrescriptionRepository>(),uploadDownloadRepository: Get.find<ImageUploadDownloadRepository>()));
//   }
// }
