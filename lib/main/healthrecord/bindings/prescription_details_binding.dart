// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import '../../../base/base_binding.dart';
// import '../data/lab_report_api_data_provider.dart';
// import '../data/prescription_api_data_provider.dart';
// import '../data/prescription_repository.dart';
// import '../presentation/controller/prescription_details_controller.dart';
//
// class PrescriptionDetailsBinding extends BaseBinding {
//   @override
//   void dependencies() {
//     Get.put(PrescriptionDataProvider());
//     Get.put(LabReportDataProvider());
//     Get.put(PrescriptionRepository(Get.find<PrescriptionDataProvider>(),Get.find<LabReportDataProvider>()));
//     Get.put(PrescriptionDetailsController(repository: Get.find<PrescriptionRepository>()));
//   }
// }
