// import 'dart:io';
// import 'dart:isolate';
// import 'dart:ui';
//
// import 'package:cmed_user_app_flutter/api/all_url.dart';
// import 'package:cmed_user_app_flutter/env/environment.dart';
// import 'package:cmed_user_app_flutter/main/healthrecord/data/i_prescription_base_repository.dart';
// import 'package:cmed_user_app_flutter/utils/color_util.dart';
// import 'package:cmed_user_app_flutter/utils/date_utils.dart';
// import 'package:cmed_user_app_flutter/utils/file_utils.dart';
// import 'package:flutter_downloader/flutter_downloader.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
// import 'package:share_plus/share_plus.dart';
//
// import '../../../../base/base_controller.dart';
// import '../../../../prefkey/pref_key.dart';
// import '../../domain/dto/prescription_dto.dart';
//
// class PrescriptionDetailsController extends IBaseController {
//   dynamic argumentData = Get.arguments;
//   var prescriptionLink = "".obs;
//   var prescription = PrescriptionDTO().obs;
//   var filePath = "".obs;
//   var isDownload = false.obs;
//   var noDataAvailable = false.obs;
//
//   late String _localPath;
//   int fileCount = 0;
//   final ReceivePort _port = ReceivePort();
//
//   final IPrescriptionBaseRepository repository;
//
//   PrescriptionDetailsController({required this.repository});
//
//   @override
//   void onInit() {
//     prescription.value = (argumentData[0][PRESCRIPTION] as PrescriptionDTO);
//     prescriptionLink.value = getPrescriptionLink(prescription.value.id);
//     _bindBackgroundIsolate();
//     FlutterDownloader.registerCallback(downloadCallback, step: 1);
//     _prepare();
//     super.onInit();
//   }
//
//   String getPrescriptionLink(int? prescriptionId) {
//     return "${Environment.environment?.baseUrl}${AllUrl.getPrescriptionFileUrl(prescriptionId, getStorage.read(PrefKey.keyAccessToken))}";
//   }
//
//   Future<void> _prepare() async {
//     final hasGranted = await FileUtils.checkPermission();
//     if (hasGranted) {
//       await _prepareSaveDir();
//     }
//   }
//
//   Future<void> _prepareSaveDir() async {
//     _localPath = (await FileUtils.findLocalPath())!;
//     final savedDir = Directory(_localPath);
//     final hasExisted = savedDir.existsSync();
//     if (!hasExisted) {
//       await savedDir.create();
//     }
//     getCount();
//     getFile();
//   }
//
//   void getCount() {
//     var file = File("$_localPath/${_getFileName()}");
//     if (file.existsSync()) {
//       fileCount++;
//       getCount();
//     } else {
//       return;
//     }
//   }
//
//   Future<void> getFile() async {
//     isLoading.value = true;
//     await FlutterDownloader.enqueue(
//       url: prescriptionLink.value,
//       savedDir: _localPath,
//       saveInPublicStorage: false,
//       fileName: _getFileName(),
//       showNotification: false,
//       // show download progress in status bar (for Android)
//       openFileFromNotification:
//           false, // click on notification to open downloaded file (for Android)
//     );
//   }
//
//   Future<void> _downloadFile() async {
//     isLoading.value = true;
//     await FlutterDownloader.enqueue(
//       url: prescriptionLink.value,
//       savedDir: _localPath,
//       requiresStorageNotLow: false,
//       saveInPublicStorage: isDownload.value,
//       fileName: _getFileName(),
//       showNotification: isDownload.value,
//       // show download progress in status bar (for Android)
//       openFileFromNotification: isDownload
//           .value, // click on notification to open downloaded file (for Android)
//     );
//   }
//
//   Future<void> download() async {
//     Fluttertoast.showToast(msg: 'msg_download_started'.tr);
//     isDownload.value = true;
//     _downloadFile();
//   }
//
//   Future<void> shareFile() async {
//     if (filePath.value.isEmpty) {
//       Fluttertoast.showToast(msg: 'nothing_to_share'.tr);
//     }
//     Share.shareFiles([filePath.value], subject: "Share prescription:");
//   }
//
//   String _getFileName() {
//     var n = prescription.value.patientName
//         ?.replaceAll("MD", "")
//         .replaceAll("Md", "");
//     var split = n?.split(" ");
//     var name = split?[0];
//     if ((split?.length ?? 0) >= 2 && (split?[1].length ?? 0) <= 4) {
//       name = "${name}_${split?[1]}";
//     }
//     if (fileCount > 0) {
//       return "${(name?.length ?? 0) > 10 ? "p_" : "prescription_"}${prescription.value.id}_${name?.replaceAll('.', '')}_${CustomDateUtils.format(prescription.value.createdAt, format: CustomDateUtils.DD_MM_YYYY).replaceAll(" ", "_")}($fileCount).pdf"
//           .replaceAll('null', '')
//           .replaceAll("__", "_");
//     } else {
//       return "${(name?.length ?? 0) > 10 ? "p_" : "prescription_"}${prescription.value.id}_${name?.replaceAll('.', '')}_${CustomDateUtils.format(prescription.value.createdAt, format: CustomDateUtils.DD_MM_YYYY).replaceAll(" ", "_")}.pdf"
//           .replaceAll('null', '')
//           .replaceAll("__", "_");
//     }
//   }
//
//   @pragma('vm:entry-point')
//   static void downloadCallback(
//     String id,
//     int status,
//     int progress,
//   ) {
//     print(
//       'Callback on background isolate: '
//       'task ($id) is in status ($status) and process ($progress)',
//     );
//
//     final SendPort? send = IsolateNameServer.lookupPortByName(downloadPortName);
//     send?.send([id, status, progress]);
//   }
//
//   @override
//   void dispose() {
//     _unbindBackgroundIsolate();
//     super.dispose();
//   }
//
//   void _bindBackgroundIsolate() {
//     final isSuccess = IsolateNameServer.registerPortWithName(
//       _port.sendPort,
//       downloadPortName,
//     );
//     if (!isSuccess) {
//       _unbindBackgroundIsolate();
//       _bindBackgroundIsolate();
//       return;
//     }
//     _port.listen((dynamic data) {
//         final taskId = (data as List<dynamic>)[0] as String;
//         final status = data[1];
//         final progress = data[2] as int;
//
//         print(
//           'Callback on UI isolate: '
//           'task ($taskId) is in status ($status) and process ($progress)',
//         );
//         if (status == DownloadTaskStatus.complete.value &&
//             progress == 100) {
//           filePath.value = "$_localPath/${_getFileName()}";
//           isLoading.value = false;
//           noDataAvailable.value = true;
//           noDataAvailable.value = false;
//           if (isDownload.value) {
//             if (Platform.isIOS) {
//               Share.shareFiles(['$filePath'],
//                   subject: 'label_save_to_files'.tr);
//             } else {
//               Fluttertoast.showToast(
//                   msg: 'msg_download_complete'.tr,
//                   backgroundColor: CMEDColor.colorGreen,
//                   toastLength: Toast.LENGTH_LONG);
//             }
//             isDownload.value = false;
//           }
//         } else if (status == DownloadTaskStatus.failed.value) {
//           isLoading.value = false;
//           noDataAvailable.value = true;
//         }
//       },
//       onDone: () {
//         print("port listen done");
//       },
//       onError: (error) {
//         print("port error : $error");
//       },
//     );
//   }
//
//   void _unbindBackgroundIsolate() {
//     IsolateNameServer.removePortNameMapping(downloadPortName);
//   }
//
//   static const downloadPortName = "downloader_send_port";
// }
